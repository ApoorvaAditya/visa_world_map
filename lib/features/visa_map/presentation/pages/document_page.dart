import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/services/document_impact.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/changes_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What one of your documents does for you, while the globe shows only the
/// places where it makes a difference.
class DocumentPage extends StatelessWidget {
  /// Creates the page of the document with [id].
  const new(this.id, {super.key});

  /// Which document; `None` when the address makes no sense.
  final Option<UniqueId> id;

  @override
  Widget build(BuildContext context) => MapReadyBuilder(
    builder: (context, view) => _Content(id: id, view: view),
  );
}

class _Content extends HookWidget {
  const new({required this.id, required this.view});

  final Option<UniqueId> id;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final impact = useMemoized(
      () => id.flatMap((id) => documentImpact(view, id)),
      // The filter of the map does not matter here.
      [id, view.catalog, view.documents, view.today],
    );
    return impact.match(
      () => ChangesPage(
        title: l10n.tabDocuments,
        lines: [l10n.unknownDocument],
        sections: const [],
      ),
      (impact) => _page(context, impact),
    );
  }

  Widget _page(BuildContext context, DocumentImpact impact) {
    final l10n = context.l10n;
    final document = impact.subject;
    final place = view.catalog.places[document.issuer];
    return ChangesPage(
      title: context.placeNames.nameOf(document.issuer),
      picture: place == null
          ? null
          : PlaceFlag(place, size: context.mapTokens.flagLarge),
      action: DrawerIconButton(
        icon: AppIcons.edit,
        label: l10n.editDocument,
        onPressed: () =>
            EditDocumentRoute(id: document.id.value).push<void>(context),
      ),
      lines: [
        [document.kind(l10n), ?document.detail(l10n)].join(', '),
        l10n.issuedOn(document.issued.label(l10n)),
        if (document.expiry case Some(value: final date))
          if (date.isBefore(view.today))
            l10n.expiredOn(date.label(l10n))
          else
            l10n.validUntil(date.label(l10n)),
        ...switch ((document, impact)) {
          // It never changes anything, so say why, not that nothing does.
          (TransitVisa(), _) => [l10n.transitVisaHint],
          (_, ImpactOnEverything(:final changes)) => [
            l10n.impactEverything,
            // Only its own country: the app has no rules for it.
            if (changes.length <= 1) l10n.passportNoData,
          ],
          (_, ImpactOnPlaces(:final changes)) when changes.isEmpty => [
            l10n.impactNone,
          ],
          (_, ImpactOnPlaces()) => const <String>[],
          (_, ImpactInPast(:final changes)) when changes.isEmpty => [
            l10n.impactPastNone,
          ],
          (_, ImpactInPast(:final day)) => [l10n.impactPast(day.label(l10n))],
        },
      ],
      sections: switch (impact) {
        ImpactOnEverything(:final changes) => _byStatus(l10n, changes),
        ImpactOnPlaces(:final changes) => _byKind(l10n, changes),
        ImpactInPast(:final changes) => _byKind(l10n, changes, past: true),
      },
    );
  }

  /// How you get in, the easiest way first.
  List<Widget> _byStatus(
    AppLocalizations l10n,
    Iterable<PlaceChange> changes,
  ) => [
    for (final status in AccessStatus.groups)
      if ([
            for (final change in changes)
              if (change.after.status == status) change,
          ]
          case final group && [_, ...])
        PlaceChangesSection(
          title: l10n.headingWithCount(status.label(l10n), group.length),
          changes: group,
          catalog: view.catalog,
        ),
  ];

  /// What it adds to your other documents, or added while it was valid.
  List<Widget> _byKind(
    AppLocalizations l10n,
    Iterable<PlaceChange> changes, {
    bool past = false,
  }) {
    final opened = changes.where((change) => change.isOpening).toList();
    final eased = [
      for (final change in changes)
        if (change.kind == ChangeKind.easier && !change.isOpening) change,
    ];
    final others = [
      for (final change in changes)
        if (change.kind != ChangeKind.easier) change,
    ];
    return [
      for (final (title, changes) in [
        (
          past
              ? l10n.impactOpened(opened.length)
              : l10n.impactOpens(opened.length),
          opened,
        ),
        (
          past
              ? l10n.impactEased(eased.length)
              : l10n.impactEases(eased.length),
          eased,
        ),
        (
          past
              ? l10n.impactStayed(others.length)
              : l10n.impactStay(others.length),
          others,
        ),
      ])
        if (changes.isNotEmpty)
          PlaceChangesSection(
            title: title,
            changes: changes,
            catalog: view.catalog,
          ),
    ];
  }
}
