import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_picker.dart';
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
      [view.catalog, view.documents, view.date],
    );
    final hasRules = view.passports.any(
      (passport) => view.catalog.passports.containsKey(passport.issuer),
    );
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
      sliver: SliverList.list(
        children: [
          if (view.passports.isEmpty) ...[
            Text(l10n.planNoPassport),
            SizedBox(height: context.spacing.md),
            const Center(child: AddPassportButton()),
          ] else if (!hasRules)
            Text(l10n.headlineNoRules)
          else ...[
            _GoalButton(view.catalog),
            if (ideas.isEmpty)
              Padding(
                padding: EdgeInsets.all(context.spacing.md),
                child: Text(l10n.planEmpty, textAlign: TextAlign.center),
              ),
            for (final (index, idea) in ideas.indexed) ...[
              if (index > 0) const Divider(height: 0.5, thickness: 0.5),
              _Idea(
                // Keeps an open list open.
                key: ValueKey(idea.issuer),
                idea: idea,
                catalog: view.catalog,
              ),
            ],
            Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.md),
              child: Text(
                l10n.planAssumption,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ],
      ),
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

class _Idea extends HookWidget {
  const new({required this.idea, required this.catalog, super.key});

  static const int _examples = 3;

  final VisaIdea idea;
  final VisaCatalog catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final large = context.hasLargeText;
    final count = idea.newPlaces.length;
    final showAll = useState(false);
    // New places first. What the visa is for goes without saying.
    final (issued, others) = idea.changes.items.partition(
      (change) => change.after.status != AccessStatus.covered,
    );
    final (easier, opened) = others.partition(idea.newPlaces.contains);
    final changes = [
      ...names.sortedChanges(opened),
      ...names.sortedChanges(easier),
      ...names.sortedChanges(issued),
    ];
    // Countries are better known than islands that belong to one.
    final (territories, countries) = names
        .sortedChanges(opened.isEmpty ? easier : opened)
        .partition(
          (change) => catalog.places[change.place]?.issuesDocuments ?? false,
        );
    Widget line(String text) => Text(
      text,
      style: context.textTheme.bodyMedium?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.md),
      child: Flex(
        direction: large ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: large
            ? CrossAxisAlignment.stretch
            : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.md,
        children: [
          LeadingNumber(
            count,
            caption: l10n.planNewCaption(count),
            semanticLabel: l10n.planNew(count),
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.xs,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    idea.issuer.visaLabel(l10n, names),
                    style: context.textTheme.headlineSmall,
                  ),
                ),
                line(idea.application.label(l10n)),
                if (showAll.value) ...[
                  if (idea.easierPlaces > 0)
                    line(l10n.planEasier(idea.easierPlaces)),
                  if (idea.newWithCondition > 0)
                    line(l10n.planConditions(idea.newWithCondition)),
                  if (idea.newWithSingleEntry < count)
                    line(l10n.planSingleEntry(idea.newWithSingleEntry)),
                  if (idea.lessFrom.isNotEmpty)
                    line(
                      l10n.planLessFrom(
                        joinOr(l10n, [
                          for (final code in names.sorted(idea.lessFrom))
                            names.nameOf(code),
                        ]),
                      ),
                    ),
                  for (final change in changes)
                    if (catalog.places[change.place] case final Place place)
                      PlaceChangeRow(place: place, change: change),
                ] else
                  line(
                    l10n.planExamples(
                      [
                        for (final change
                            in countries
                                .followedBy(territories)
                                .take(_examples))
                          names.nameOf(change.place),
                      ].join(', '),
                    ),
                  ),
                ShowAllButton(count: changes.length, showAll: showAll),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
