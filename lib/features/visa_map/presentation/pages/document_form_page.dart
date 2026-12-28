import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/adaptive_confirmation.dart';
import 'package:visa_world_map/design_system/adaptive_date_picker.dart';
import 'package:visa_world_map/design_system/adaptive_segmented_control.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_picker.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

part 'document_form_page.freezed.dart';

/// What a form is about.
@freezed
sealed class DocumentFormTarget with _$DocumentFormTarget {
  /// A document that does not exist yet and starts as [kind].
  const factory newDocument(DocumentKind kind) = NewDocument;

  /// The document with [id], as it is in the address. There may be none.
  const factory existing(String id) = ExistingDocument;
}

/// Form for a passport, visa or residence permit.
class DocumentFormPage extends StatelessWidget {
  /// Creates the page.
  const new(this.target, {super.key});

  /// What the form is about.
  final DocumentFormTarget target;

  @override
  Widget build(BuildContext context) => GroupedPage(
    title: switch (target) {
      NewDocument() => context.l10n.addDocument,
      ExistingDocument() => context.l10n.editDocument,
    },
    children: [
      // The first load only: an address can lead straight to this page.
      BlocBuilder<TravelDocumentsBloc, TravelDocumentsState>(
        buildWhen: (previous, _) => previous is TravelDocumentsInitial,
        builder: (context, stored) => BlocBuilder<VisaMapBloc, VisaMapState>(
          buildWhen: (previous, _) => previous is! VisaMapReady,
          builder: (context, state) => switch ((stored, state)) {
            (TravelDocumentsInitial(), _) ||
            (_, VisaMapLoading() || VisaMapFailed()) => const SizedBox.shrink(),
            (
              TravelDocumentsReady(:final documents),
              VisaMapReady(:final view),
            ) =>
              _formFor(context, view, documents),
            (TravelDocumentsUnavailable(), VisaMapReady(:final view)) =>
              _formFor(context, view, const []),
          },
        ),
      ),
    ],
  );

  Widget _formFor(
    BuildContext context,
    MapView view,
    List<TravelDocument> documents,
  ) => switch (target) {
    NewDocument(:final kind) => _Form(view: view, start: left(kind)),
    ExistingDocument(:final id) =>
      documents
          .where((document) => document.id.value == id)
          .firstOption
          .match(
            () => Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: Text(
                context.l10n.unknownDocument,
                textAlign: TextAlign.center,
              ),
            ),
            (document) => _Form(view: view, start: right(document)),
          ),
  };
}

class _Form extends HookWidget {
  const new({required this.view, required this.start});

  final MapView view;

  /// The kind of a new document, or the document to change.
  final Either<DocumentKind, TravelDocument> start;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final old = start.toOption().toNullable();
    final id = useMemoized(() => old?.id ?? getIt<IdGenerator>().next());
    final kind = useState(
      start.match(
        (kind) => kind,
        (document) => switch (document) {
          Passport() => DocumentKind.passport,
          Visa() => DocumentKind.visa,
          ResidencePermit() => DocumentKind.permit,
        },
      ),
    );
    final issuer = useState<PlaceCode?>(old?.issuer);
    final validity = useState(old?.validity ?? Validity.unknown);
    final entries = useState(switch (old) {
      Visa(:final entries) => entries,
      _ => VisaEntries.multiple,
    });
    final duration = useState(switch (old) {
      ResidencePermit(:final duration) => duration,
      _ => PermitDuration.temporary,
    });

    // The pickers offer no day that would be refused here.
    void setValidity(
      Option<CalendarDate> issued,
      Option<CalendarDate> expiry,
    ) => validity.value = Validity.create(
      issued: issued,
      expiry: expiry,
    ).getOrElse((_) => validity.value);

    void save(PlaceCode issuer) {
      context.read<TravelDocumentsBloc>().add(
        TravelDocumentsEvent.saved(switch (kind.value) {
          DocumentKind.passport => TravelDocument.passport(
            id: id,
            issuer: issuer,
            validity: validity.value,
          ),
          DocumentKind.visa => TravelDocument.visa(
            id: id,
            issuer: issuer,
            validity: validity.value,
            entries: entries.value,
          ),
          DocumentKind.permit => TravelDocument.residencePermit(
            id: id,
            issuer: issuer,
            validity: validity.value,
            duration: duration.value,
          ),
        }),
      );
      context.pop();
    }

    Future<void> delete(UniqueId id) async {
      final bloc = context.read<TravelDocumentsBloc>();
      final confirmed = await confirmDeletion(
        context,
        title: l10n.deleteTitle,
        message: l10n.deleteMessage,
        confirmLabel: l10n.deleteButton,
        cancelLabel: l10n.cancelButton,
      );
      if (confirmed && context.mounted) {
        bloc.add(TravelDocumentsEvent.deleted(id));
        // The page below is about this document, too.
        const MapRoute().go(context);
      }
    }

    final chosen = issuer.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: context.spacing.xl),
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
        GroupedSection(
          header: l10n.fieldIssuer,
          children: [
            _IssuerRow(
              place: chosen == null ? null : view.catalog.places[chosen],
              hasRules:
                  kind.value != DocumentKind.passport ||
                  view.catalog.passports.containsKey(chosen),
              onTap: () async {
                final picked = await pickPlace(
                  context,
                  catalog: view.catalog,
                  purpose: kind.value == DocumentKind.passport
                      ? PickerPurpose.passport
                      : PickerPurpose.entryDocument,
                );
                if (picked != null && context.mounted) issuer.value = picked;
              },
            ),
          ],
        ),
        switch (kind.value) {
          DocumentKind.passport => const SizedBox.shrink(),
          DocumentKind.visa => _Labelled(
            label: l10n.fieldEntries,
            child: AdaptiveSegmentedControl<VisaEntries>(
              values: VisaEntries.values,
              selected: entries.value,
              semanticLabel: l10n.fieldEntries,
              labelOf: (value) => value.label(l10n),
              onChanged: (value) => entries.value = value,
            ),
          ),
          DocumentKind.permit => _Labelled(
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
        _DateSection(
          header: l10n.fieldIssued,
          footer: l10n.fieldIssuedHelp,
          addLabel: l10n.addIssued,
          clearLabel: l10n.fieldIssuedClear,
          pickerTitle: l10n.issuedPickerTitle,
          date: validity.value.issued,
          first: CalendarDate.of(DateTime(view.today.local.year - 60)),
          last: validity.value.expiry
              .filter((day) => day.isBefore(view.today))
              .getOrElse(() => view.today),
          today: view.today,
          onChanged: (issued) => setValidity(issued, validity.value.expiry),
        ),
        _DateSection(
          header: l10n.fieldExpiry,
          addLabel: l10n.addExpiry,
          clearLabel: l10n.fieldExpiryClear,
          pickerTitle: l10n.expiryPickerTitle,
          date: validity.value.expiry,
          first: validity.value.issued.getOrElse(
            () => CalendarDate.of(DateTime(view.today.local.year - 20)),
          ),
          last: CalendarDate.of(DateTime(view.today.local.year + 50, 12, 31)),
          today: view.today,
          onChanged: (expiry) => setValidity(validity.value.issued, expiry),
        ),
        AdaptiveButton(
          label: l10n.saveButton,
          onPressed: chosen == null ? null : () => save(chosen),
        ),
        if (old != null) ...[
          SizedBox(height: context.spacing.sm),
          AdaptiveButton(
            label: l10n.deleteButton,
            emphasis: ButtonEmphasis.destructive,
            onPressed: () => delete(old.id),
          ),
        ],
      ],
    );
  }
}

/// A control under its name, placed like a [GroupedSection].
class _Labelled extends StatelessWidget {
  const new({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
          child: Semantics(
            header: true,
            child: Text(
              label,
              style: context.textTheme.titleSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        child,
      ],
    ),
  );
}

class _IssuerRow extends StatelessWidget {
  const new({required this.place, required this.hasRules, required this.onTap});

  final Place? place;
  final bool hasRules;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedRow(
      leading: switch (place) {
        null => null,
        final Place place => PlaceFlag(place),
      },
      title: Text(switch (place) {
        null => l10n.fieldIssuerHint,
        final Place place => context.placeNames.nameOf(place.code),
      }),
      subtitle: place != null && !hasRules ? Text(l10n.passportNoData) : null,
      trailing: Icon(AppIcons.choose.of(context)),
      onTap: onTap,
    );
  }
}

/// A day that may be left out.
class _DateSection extends StatelessWidget {
  const new({
    required this.header,
    required this.addLabel,
    required this.clearLabel,
    required this.pickerTitle,
    required this.date,
    required this.first,
    required this.last,
    required this.today,
    required this.onChanged,
    this.footer,
  });

  final String header;
  final String? footer;

  /// Stands in the row while there is no day.
  final String addLabel;
  final String clearLabel;
  final String pickerTitle;
  final Option<CalendarDate> date;

  /// The days to choose from.
  final CalendarDate first;
  final CalendarDate last;
  final CalendarDate today;
  final ValueChanged<Option<CalendarDate>> onChanged;

  @override
  Widget build(BuildContext context) => GroupedSection(
    header: header,
    footer: footer,
    children: [
      GroupedRow(
        leading: Icon(AppIcons.calendar.of(context)),
        title: Text(
          date.match(() => addLabel, (date) => date.label(context.l10n)),
        ),
        trailing: Icon(AppIcons.choose.of(context)),
        onTap: () async {
          final picked = await pickDate(
            context,
            title: pickerTitle,
            initialDate: date
                .getOrElse(() => today.isAfter(last) ? last : today)
                .local,
            firstDate: first.local,
            lastDate: last.local,
          );
          if (picked != null && context.mounted) {
            onChanged(Some(CalendarDate.of(picked)));
          }
        },
      ),
      // A row of its own: screen readers take a button inside another row for
      // a part of it.
      if (date.isSome())
        GroupedRow(
          leading: Icon(AppIcons.close.of(context)),
          title: Text(clearLabel),
          onTap: () => onChanged(const None()),
        ),
    ],
  );
}
