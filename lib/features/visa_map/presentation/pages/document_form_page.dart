import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/adaptive_segmented_control.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_picker.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Form for a passport, visa or residence permit: a new one, or the one with
/// [id].
class DocumentFormPage extends StatelessWidget {
  /// Creates the page.
  const new({this.id, this.kind = DocumentKind.visa, super.key});

  /// Identifier of an existing document.
  final String? id;

  /// What a new document starts as.
  final DocumentKind kind;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        id == null ? context.l10n.addDocument : context.l10n.editDocument,
      ),
    ),
    body: ConstrainedContent(
      maxWidth: 560,
      // The first load only: an address can lead straight to this page.
      child: BlocBuilder<TravelDocumentsBloc, TravelDocumentsState>(
        buildWhen: (previous, _) => previous is TravelDocumentsInitial,
        builder: (context, stored) => BlocBuilder<VisaMapBloc, VisaMapState>(
          buildWhen: (previous, _) => previous is! VisaMapReady,
          builder: (context, state) => switch ((stored, state)) {
            (
              TravelDocumentsReady(:final documents),
              final VisaMapReady ready,
            ) =>
              _Form(
                state: ready,
                existing: documents
                    .where((document) => document.id.value == id)
                    .firstOption
                    .toNullable(),
                kind: kind,
              ),
            _ => const SizedBox.shrink(),
          },
        ),
      ),
    ),
  );
}

class _Form extends HookWidget {
  const new({required this.state, required this.existing, required this.kind});

  final VisaMapReady state;
  final TravelDocument? existing;
  final DocumentKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final old = existing;
    final id = useMemoized(() => old?.id ?? getIt<IdGenerator>().next());
    final kind = useState(switch (old) {
      null => this.kind,
      Passport() => DocumentKind.passport,
      Visa() => DocumentKind.visa,
      ResidencePermit() => DocumentKind.permit,
    });
    final issuer = useState<PlaceCode?>(old?.issuer);
    final expiry = useState(old?.expiry ?? const None());
    final entries = useState(switch (old) {
      Visa(:final entries) => entries,
      _ => VisaEntries.multiple,
    });
    final duration = useState(switch (old) {
      ResidencePermit(:final duration) => duration,
      _ => PermitDuration.temporary,
    });

    void close() =>
        context.canPop() ? context.pop() : const MapRoute().go(context);

    void save(PlaceCode issuer) {
      context.read<TravelDocumentsBloc>().add(
        TravelDocumentsEvent.saved(switch (kind.value) {
          DocumentKind.passport => TravelDocument.passport(
            id: id,
            issuer: issuer,
            expiry: expiry.value,
          ),
          DocumentKind.visa => TravelDocument.visa(
            id: id,
            issuer: issuer,
            expiry: expiry.value,
            entries: entries.value,
          ),
          DocumentKind.permit => TravelDocument.residencePermit(
            id: id,
            issuer: issuer,
            expiry: expiry.value,
            duration: duration.value,
          ),
        }),
      );
      close();
    }

    Future<void> delete(UniqueId id) async {
      final bloc = context.read<TravelDocumentsBloc>();
      final confirmed = await _confirmDelete(context);
      if (confirmed && context.mounted) {
        bloc.add(TravelDocumentsEvent.deleted(id));
        close();
      }
    }

    final chosen = issuer.value;
    return ListView(
      padding: EdgeInsets.all(context.spacing.md),
      children: [
        _Field(
          label: l10n.fieldKind,
          child: AdaptiveSegmentedControl<DocumentKind>(
            values: DocumentKind.values,
            selected: kind.value,
            semanticLabel: l10n.fieldKind,
            labelOf: (value) => switch (value) {
              DocumentKind.passport => l10n.kindPassport,
              DocumentKind.visa => l10n.kindVisa,
              DocumentKind.permit => l10n.kindPermitShort,
            },
            onChanged: (value) => kind.value = value,
          ),
        ),
        _Field(
          label: l10n.fieldIssuer,
          child: _IssuerTile(
            place: chosen == null ? null : state.catalog.places[chosen],
            hasRules:
                kind.value != DocumentKind.passport ||
                state.catalog.passports.containsKey(chosen),
            onTap: () async {
              final picked = await pickIssuer(
                context,
                catalog: state.catalog,
                forPassport: kind.value == DocumentKind.passport,
              );
              if (picked != null && context.mounted) issuer.value = picked;
            },
          ),
        ),
        switch (kind.value) {
          DocumentKind.passport => const SizedBox.shrink(),
          DocumentKind.visa => _Field(
            label: l10n.fieldEntries,
            child: AdaptiveSegmentedControl<VisaEntries>(
              values: VisaEntries.values,
              selected: entries.value,
              semanticLabel: l10n.fieldEntries,
              labelOf: (value) => value.label(l10n),
              onChanged: (value) => entries.value = value,
            ),
          ),
          DocumentKind.permit => _Field(
            label: l10n.fieldPermit,
            child: AdaptiveSegmentedControl<PermitDuration>(
              values: PermitDuration.values,
              selected: duration.value,
              semanticLabel: l10n.fieldPermit,
              labelOf: (value) => value.label(l10n),
              onChanged: (value) => duration.value = value,
            ),
          ),
        },
        _Field(
          label: l10n.fieldExpiry,
          child: _ExpiryTile(
            expiry: expiry.value,
            today: state.today,
            onChanged: (value) => expiry.value = value,
          ),
        ),
        SizedBox(height: context.spacing.sm),
        AdaptiveButton(
          label: l10n.saveButton,
          onPressed: chosen == null ? null : () => save(chosen),
        ),
        if (old != null) ...[
          SizedBox(height: context.spacing.sm),
          AdaptiveButton(
            label: l10n.deleteButton,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () => delete(old.id),
          ),
        ],
      ],
    );
  }
}

Future<bool> _confirmDelete(BuildContext context) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog.adaptive(
        title: Text(context.l10n.deleteTitle),
        content: Text(context.l10n.deleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancelButton),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.deleteButton),
          ),
        ],
      ),
    ) ??
    false;

class _Field extends StatelessWidget {
  const new({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: [
        Text(label, style: context.textTheme.titleSmall),
        child,
      ],
    ),
  );
}

class _IssuerTile extends StatelessWidget {
  const new({required this.place, required this.hasRules, required this.onTap});

  final Place? place;
  final bool hasRules;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _Tile(
      leading: switch (place) {
        null => null,
        final Place place => PlaceFlag(place),
      },
      title: switch (place) {
        null => l10n.fieldIssuerHint,
        final Place place => context.placeNames.nameOf(place.code),
      },
      subtitle: place != null && !hasRules ? l10n.passportNoData : null,
      trailing: Icon(AppIcons.choose.material),
      onTap: onTap,
    );
  }
}

class _ExpiryTile extends StatelessWidget {
  const new({
    required this.expiry,
    required this.today,
    required this.onChanged,
  });

  final Option<CalendarDate> expiry;
  final CalendarDate today;
  final ValueChanged<Option<CalendarDate>> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _Tile(
      leading: Icon(AppIcons.calendar.material),
      title: expiry.match(
        () => l10n.fieldExpiryHint,
        (date) => date.label(l10n),
      ),
      trailing: expiry.isNone()
          ? null
          : IconButton(
              tooltip: l10n.fieldExpiryClear,
              icon: Icon(AppIcons.close.material),
              onPressed: () => onChanged(const None()),
            ),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: expiry.getOrElse(() => today).local,
          firstDate: DateTime(today.local.year - 20),
          lastDate: DateTime(today.local.year + 50, 12, 31),
        );
        if (picked != null && context.mounted) {
          onChanged(Some(CalendarDate.of(picked)));
        }
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const new({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.leading,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colorScheme.surfaceContainerHigh,
    borderRadius: BorderRadius.circular(16),
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      leading: leading,
      title: Text(title),
      subtitle: switch (subtitle) {
        null => null,
        final String text => Text(text),
      },
      trailing: trailing,
      onTap: onTap,
    ),
  );
}
