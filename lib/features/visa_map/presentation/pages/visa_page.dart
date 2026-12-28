import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/changes_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/issuer_flag.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// What the visa of one country or zone would open, while the globe shows how
/// that would look.
class VisaPage extends StatelessWidget {
  /// Creates the page of the visa from [issuer].
  const new(this.issuer, {super.key});

  /// Whose visa; `None` when the address makes no sense.
  final Option<Issuer> issuer;

  @override
  Widget build(BuildContext context) => BlocBuilder<VisaMapBloc, VisaMapState>(
    builder: (context, state) => switch (state) {
      VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      VisaMapReady(:final view) => _Content(issuer: issuer, view: view),
    },
  );
}

class _Content extends HookWidget {
  const new({required this.issuer, required this.view});

  final Option<Issuer> issuer;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final idea = useMemoized(
      () => issuer.flatMap((issuer) => visaIdeaOf(view, issuer)),
      // The filter of the map does not matter here.
      [issuer, view.catalog, view.documents, view.today],
    );
    return ChangesPage(
      title: issuer.match(
        () => l10n.planTitle,
        (issuer) => issuer.visaLabel(l10n, names),
      ),
      picture: issuer
          .map((issuer) => IssuerFlag(issuer, catalog: view.catalog, size: 32))
          .toNullable(),
      lines: idea.match(
        () => [l10n.visaWithoutChanges],
        (idea) => [
          idea.application.label(l10n),
          if (idea.newWithCondition > 0)
            l10n.planConditions(idea.newWithCondition),
          if (idea.newWithSingleEntry < idea.newPlaces.length)
            l10n.planSingleEntry(idea.newWithSingleEntry),
          if (idea.lessFrom.isNotEmpty)
            l10n.planLessFrom(
              joinOr(l10n, [
                for (final code in names.sorted(idea.lessFrom))
                  names.nameOf(code),
              ]),
            ),
        ],
      ),
      sections: idea.match(() => const [], (idea) {
        final easier = [
          for (final change in idea.changes.items)
            if (!idea.newPlaces.contains(change)) change,
        ];
        return [
          if (idea.newPlaces.isNotEmpty)
            PlaceChangesSection(
              title: l10n.planNew(idea.newPlaces.length),
              changes: idea.newPlaces,
              catalog: view.catalog,
            ),
          if (easier.isNotEmpty)
            PlaceChangesSection(
              title: idea.newPlaces.isEmpty
                  ? l10n.timelineEasier(easier.length)
                  : l10n.planEasier(easier.length),
              changes: easier,
              catalog: view.catalog,
            ),
        ];
      }),
    );
  }
}
