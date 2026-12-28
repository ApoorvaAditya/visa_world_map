import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/issuer_flag.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_picker.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/summary_row.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Which visa to get next: the one that opens the most, or the best one for
/// a country the user picks. A sliver.
class PlanTab extends HookWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ideas = useMemoized(
      () => visaIdeas(view),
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
          inset(_GoalButton(view.catalog)),
          SizedBox(height: context.spacing.sm),
          if (ideas.isEmpty)
            Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: Text(l10n.planEmpty, textAlign: TextAlign.center),
            ),
          for (final (index, idea) in ideas.indexed) ...[
            if (index > 0) inset(const Divider(height: 0.5, thickness: 0.5)),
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

/// Asks for a country, and opens its page, which compares visas for it.
class _GoalButton extends StatelessWidget {
  const new(this.catalog);

  final VisaCatalog catalog;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    style: FilledButton.styleFrom(
      minimumSize: const Size(0, 48),
      backgroundColor: context.colorScheme.surfaceContainerHigh,
      foregroundColor: context.colorScheme.onSurface,
      textStyle: context.textTheme.labelLarge,
    ),
    icon: Icon(AppIcons.search.of(context), size: 20),
    label: Text(context.l10n.planGoalButton),
    onPressed: () async {
      final picked = await pickPlace(
        context,
        catalog: catalog,
        purpose: PickerPurpose.destination,
      );
      if (picked == null || !context.mounted) return;
      await CountryRoute(code: picked.value).push<void>(context);
    },
  );
}

class _Idea extends StatelessWidget {
  const new({required this.idea, required this.catalog});

  static const int _examples = 3;

  final VisaIdea idea;
  final VisaCatalog catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final count = idea.newPlaces.length;
    // What the visa is for goes without saying.
    final others = idea.changes.items.where(
      (change) => change.after.status != AccessStatus.covered,
    );
    final opened = others.where(idea.newPlaces.contains);
    // Countries are better known than islands that belong to one.
    final (territories, countries) = names
        .sortedChanges(opened.isEmpty ? others : opened)
        .partition(
          (change) => catalog.places[change.place]?.issuesDocuments ?? false,
        );
    return SummaryRow(
      leading: IssuerFlag(idea.issuer, catalog: catalog, size: 32),
      title: idea.issuer.visaLabel(l10n, names),
      lines: [
        FactDetail(idea.application.label(l10n)),
        FactDetail(
          l10n.planExamples(
            [
              for (final change
                  in countries.followedBy(territories).take(_examples))
                names.nameOf(change.place),
            ].join(', '),
          ),
        ),
      ],
      trailing: LeadingNumber(
        count,
        caption: l10n.planNewCaption(count),
        semanticLabel: l10n.planNew(count),
      ),
      onTap: () {
        uncoverGlobe(context);
        VisaRoute.of(idea.issuer).push<void>(context).ignore();
      },
    );
  }
}
