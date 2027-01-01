import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/issuer_flag.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/summary_row.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Which visa or residence permit to get next: those that open the most come
/// first. A sliver.
class PlanList extends HookWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ideas = useMemoized(
      () => ideasToPlan(view),
      // The filter of the map does not matter here.
      [view.catalog, view.documents, view.today],
    );
    final hasRules = view.passports.any(
      (passport) => view.catalog.passports.containsKey(passport.issuer),
    );
    Widget inset(Widget child) => Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
      child: child,
    );
    return SliverList.list(
      children: [
        if (view.passports.isEmpty) ...[
          inset(
            Text(
              view.endedPassport.match(
                () => l10n.planNoPassport,
                (_) => l10n.timelineNoPassport,
              ),
            ),
          ),
          SizedBox(height: context.spacing.md),
          PassportButton(view: view),
        ] else if (!hasRules)
          inset(Text(l10n.headlineNoRules))
        else ...[
          if (ideas.isEmpty)
            Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: Text(l10n.planEmpty, textAlign: TextAlign.center),
            ),
          for (final (index, idea) in ideas.indexed) ...[
            if (index > 0)
              Divider(
                height: context.strokes.hairline,
                thickness: context.strokes.hairline,
                indent: SummaryRow.textStartOf(context),
                endIndent: context.spacing.lg,
              ),
            _Idea(idea: idea, catalog: view.catalog),
          ],
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.lg,
              vertical: context.spacing.md,
            ),
            child: Text(
              l10n.planAssumption,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Idea extends StatelessWidget {
  const new({required this.idea, required this.catalog});

  final DocumentIdea idea;
  final VisaCatalog catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final count = idea.newPlaces.length;
    // Countries are better known than islands that belong to one.
    final (territories, countries) = names
        .sortedChanges(idea.newPlacesBeyond)
        .partition(
          (change) => catalog.places[change.place]?.issuesDocuments ?? false,
        );
    return SummaryRow(
      leading: IssuerFlag(
        idea.issuer,
        catalog: catalog,
        size: context.mapTokens.flagLarge,
      ),
      title: idea.kind.label(idea.issuer, l10n, names),
      lines: [
        if (idea case VisaIdea(:final application))
          FactDetail(application.label(l10n)),
        FactDetail(
          l10n.planAlsoOpens(
            [
              for (final change in countries.followedBy(territories))
                names.nameOf(change.place),
            ].join(', '),
          ),
          maxLines: 2,
        ),
      ],
      trailing: LeadingNumber(
        count,
        caption: l10n.planNewCaption(count),
        semanticLabel: l10n.planNew(count),
      ),
      onTap: () {
        uncoverGlobe(context);
        switch (idea) {
          case VisaIdea(:final issuer):
            VisaRoute.of(issuer).push<void>(context).ignore();
          case PermitIdea(:final issuer):
            PermitRoute.of(issuer).push<void>(context).ignore();
        }
      },
    );
  }
}
