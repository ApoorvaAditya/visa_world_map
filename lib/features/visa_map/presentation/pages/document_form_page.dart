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
    Iterable<TravelDocument> documents,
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

/// What a visa is good for. A transit visa is a document of its own kind.
enum _VisaChoice { single, multiple, transit }

/// Whether a residence permit has to be renewed.
enum _PermitDuration { temporary, permanent }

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
          Visa() || TransitVisa() => DocumentKind.visa,
          ResidencePermit() || PermanentResidence() => DocumentKind.permit,
        },
      ),
    );
    final issuer = useState<PlaceCode?>(old?.issuer);
    final issued = useState(Option.fromNullable(old?.issued));
    final expiry = useState(old?.expiry ?? const None());
    final visa = useState(switch (old) {
      Visa(entries: VisaEntries.single) => _VisaChoice.single,
      TransitVisa() => _VisaChoice.transit,
      _ => _VisaChoice.multiple,
    });
    final duration = useState(switch (old) {
      PermanentResidence() => _PermitDuration.permanent,
      _ => _PermitDuration.temporary,
    });
    final expires = switch ((kind.value, duration.value)) {
      (DocumentKind.permit, _PermitDuration.permanent) => false,
      (DocumentKind.permit, _PermitDuration.temporary) ||
      (DocumentKind.passport || DocumentKind.visa, _) => true,
    };
    // Nothing is wrong before the first attempt to save.
    final hasTried = useState(false);
    String? errorFor(Option<Object> value) =>
        hasTried.value && value.isNone() ? l10n.fieldRequired : null;
    final issuerKey = useMemoized(GlobalKey.new);

    /// `None` while something is missing.
    Option<TravelDocument> filledIn() => Option.Do(($) {
      final from = $(Option.fromNullable(issuer.value));
      final first = $(issued.value);
      Validity validity() => $(
        expiry.value.flatMap(
          (last) => Validity.create(issued: first, expiry: last).toOption(),
        ),
      );
      return switch (kind.value) {
        DocumentKind.passport => TravelDocument.passport(
          id: id,
          issuer: from,
          validity: validity(),
        ),
        DocumentKind.visa => switch (visa.value) {
          _VisaChoice.single => TravelDocument.visa(
            id: id,
            issuer: from,
            validity: validity(),
            entries: VisaEntries.single,
          ),
          _VisaChoice.multiple => TravelDocument.visa(
            id: id,
            issuer: from,
            validity: validity(),
            entries: VisaEntries.multiple,
          ),
          _VisaChoice.transit => TravelDocument.transitVisa(
            id: id,
            issuer: from,
            validity: validity(),
          ),
        },
        DocumentKind.permit => switch (duration.value) {
          _PermitDuration.temporary => TravelDocument.residencePermit(
            id: id,
            issuer: from,
            validity: validity(),
          ),
          _PermitDuration.permanent => TravelDocument.permanentResidence(
            id: id,
            issuer: from,
            since: first,
          ),
        },
      };
    });

    void save() => filledIn().match(
      () {
        hasTried.value = true;
        // The dates are right above the button, the country may be far away.
        if (issuerKey.currentContext case final BuildContext field
            when issuer.value == null) {
          Scrollable.ensureVisible(
            field,
            alignment: 0.1,
            duration: context.mapTokens.scrollToField,
          ).ignore();
        }
      },
      (document) {
        context.read<TravelDocumentsBloc>().add(
          TravelDocumentsEvent.saved(document),
        );
        context.pop();
      },
    );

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
          key: issuerKey,
          header: l10n.fieldIssuer,
          error: errorFor(Option.fromNullable(chosen)),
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
        // A visa has entries and a permit a duration: the form grows and
        // shrinks, and one fades into the other.
        _Smoothly(
          child: KeyedSubtree(
            key: ValueKey(kind.value),
            child: switch (kind.value) {
              DocumentKind.passport => const SizedBox(width: double.infinity),
              DocumentKind.visa => _Labelled(
                label: l10n.fieldEntries,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: context.spacing.sm,
                  children: [
                    AdaptiveSegmentedControl<_VisaChoice>(
                      values: _VisaChoice.values,
                      selected: visa.value,
                      semanticLabel: l10n.fieldEntries,
                      labelOf: (value) => switch (value) {
                        _VisaChoice.single => l10n.visaChoiceSingle,
                        _VisaChoice.multiple => l10n.visaChoiceMultiple,
                        _VisaChoice.transit => l10n.visaChoiceTransit,
                      },
                      onChanged: (value) => visa.value = value,
                    ),
                    if (visa.value == _VisaChoice.transit)
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.spacing.md,
                        ),
                        child: Text(
                          l10n.transitVisaHint,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              DocumentKind.permit => _Labelled(
                label: l10n.fieldPermit,
                child: AdaptiveSegmentedControl<_PermitDuration>(
                  values: _PermitDuration.values,
                  selected: duration.value,
                  semanticLabel: l10n.fieldPermit,
                  labelOf: (value) => switch (value) {
                    _PermitDuration.temporary => l10n.permitTemporary,
                    _PermitDuration.permanent => l10n.permitPermanent,
                  },
                  onChanged: (value) => duration.value = value,
                ),
              ),
            },
          ),
        ),
        _DateSection(
          header: l10n.fieldIssued,
          addLabel: l10n.addIssued,
          error: errorFor(issued.value),
          date: issued.value,
          first: CalendarDate.of(DateTime(view.today.local.year - 60)),
          last: expiry.value
              .filter((day) => expires && day.isBefore(view.today))
              .getOrElse(() => view.today),
          today: view.today,
          onChanged: (day) {
            issued.value = Some(day);
            // One left over from before the permit was a permanent one.
            expiry.value = expiry.value.filter((last) => !last.isBefore(day));
          },
        ),
        if (expires)
          _DateSection(
            header: l10n.fieldExpiry,
            addLabel: l10n.addExpiry,
            error: errorFor(expiry.value),
            date: expiry.value,
            first: issued.value.getOrElse(
              () => CalendarDate.of(DateTime(view.today.local.year - 20)),
            ),
            last: CalendarDate.of(DateTime(view.today.local.year + 50, 12, 31)),
            today: view.today,
            onChanged: (day) => expiry.value = Some(day),
          ),
        AdaptiveButton(label: l10n.saveButton, onPressed: save),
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

/// Grows or shrinks to its child, and fades between children with other keys.
class _Smoothly extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : context.mapTokens.fade;
    return AnimatedSize(
      duration: duration,
      curve: Curves.easeOutCubic,
      alignment: AlignmentDirectional.topCenter,
      child: AnimatedSwitcher(
        duration: duration,
        layoutBuilder: (current, previous) => Stack(
          alignment: AlignmentDirectional.topCenter,
          children: [...previous, ?current],
        ),
        child: child,
      ),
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

class _DateSection extends StatelessWidget {
  const new({
    required this.header,
    required this.addLabel,
    required this.error,
    required this.date,
    required this.first,
    required this.last,
    required this.today,
    required this.onChanged,
  });

  final String header;

  /// Stands in the row while there is no day.
  final String addLabel;
  final String? error;
  final Option<CalendarDate> date;

  /// The days to choose from.
  final CalendarDate first;
  final CalendarDate last;
  final CalendarDate today;
  final ValueChanged<CalendarDate> onChanged;

  @override
  Widget build(BuildContext context) => GroupedSection(
    header: header,
    error: error,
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
            title: header,
            initialDate: date
                .getOrElse(() => today.isAfter(last) ? last : today)
                .local,
            firstDate: first.local,
            lastDate: last.local,
          );
          if (picked != null && context.mounted) {
            onChanged(CalendarDate.of(picked));
          }
        },
      ),
    ],
  );
}
