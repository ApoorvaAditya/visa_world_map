import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/places_headline.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// How many places everyone can go to, then the places by the hardest way in.
/// A sliver.
class ComparisonSections extends HookWidget {
  /// Creates the sliver.
  const new({
    required this.friends,
    required this.view,
    required this.comparison,
    this.filter = const ISetConst({}),
    super.key,
  });

  /// Who you are compared with.
  final NonEmptyList<Friend> friends;

  /// What the map shows.
  final MapView view;

  /// Your answers next to theirs.
  final AccessComparison comparison;

  /// Only list these ways in. Empty lists everything.
  final ISet<AccessStatus> filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final standings = useMemoized(() => standingsOf(view, friends), [
      friends,
      view.documents,
      view.today,
      view.catalog,
    ]);
    final isReady = standings.every((s) => s == Standing.ready);
    final sorted = useMemoized(
      () => {
        for (final way in groupWays) way: names.sorted(comparison.of(way)),
      },
      [comparison, names],
    );
    final unready = [
      for (final (index, friend) in friends.items.indexed)
        if (standings[index + 1] != Standing.ready) friend,
    ];
    final notes = [
      ?switch (standings.first) {
        Standing.ready => null,
        Standing.noPassport => l10n.friendsYouNoPassport,
        Standing.passportNotValid => l10n.friendsYouPassportNotValid,
        Standing.noRules => l10n.friendsYouNoRules,
      },
      for (final (index, friend) in friends.items.indexed)
        ?switch (standings[index + 1]) {
          Standing.ready => null,
          Standing.noPassport => l10n.friendsTheyNoPassport(friend.name.value),
          Standing.passportNotValid => l10n.friendsTheyPassportNotValid(
            friend.name.value,
          ),
          Standing.noRules => l10n.friendsTheyNoRules(friend.name.value),
        },
    ];
    // Without the one who is left out there must still be somebody.
    final canLeaveOut = friends.length > 1;
    return SliverMainAxisGroup(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: isReady ? context.spacing.lg : context.spacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: isReady
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: context.spacing.smPlus,
                    children: [
                      PlacesHeadline(
                        count: comparison.shownCount(filter),
                        total: comparison.total,
                        isFiltered: filter.isNotEmpty,
                      ),
                      AccessBar(
                        countOf: (way) => comparison.of(way).length,
                        filter: filter,
                      ),
                    ],
                  )
                : FactCard(
                    children: [
                      for (final note in notes) FactDetail(note),
                      if (canLeaveOut)
                        for (final friend in unready)
                          TextButton(
                            onPressed: () => CompareRoute.of([
                              for (final other in friends.items)
                                if (other.id != friend.id) other.id,
                            ]).replace(context),
                            child: Text(
                              l10n.friendsLeaveOut(friend.name.value),
                            ),
                          ),
                    ],
                  ),
          ),
        ),
        if (isReady)
          for (final way in groupWays)
            if (filter.isEmpty || filter.contains(way))
              if (sorted[way] case final codes? when codes.isNotEmpty)
                _Section(
                  title: l10n.headingWithCount(
                    _titleOf(way, l10n),
                    codes.length,
                  ),
                  codes: codes,
                  places: view.catalog.places,
                  comparison: comparison,
                  friends: friends,
                ),
      ],
    );
  }

  static String _titleOf(AccessStatus way, AppLocalizations l10n) =>
      switch (way) {
        AccessStatus.home ||
        AccessStatus.covered ||
        AccessStatus.noVisa => l10n.friendsNoVisaForAnyone,
        AccessStatus.onArrival => l10n.friendsOnArrivalAtMost,
        AccessStatus.online => l10n.friendsOnlineAtMost,
        AccessStatus.embassy => l10n.friendsEmbassyForSomeone,
        AccessStatus.restricted => l10n.friendsClosedForSomeone,
        AccessStatus.noData || AccessStatus.notSet => l10n.friendsNoDataFor,
      };
}

/// The places of one way in, built as they come into sight.
class _Section extends StatelessWidget {
  const new({
    required this.title,
    required this.codes,
    required this.places,
    required this.comparison,
    required this.friends,
  });

  final String title;
  final List<PlaceCode> codes;
  final IMap<PlaceCode, Place> places;
  final AccessComparison comparison;
  final NonEmptyList<Friend> friends;

  @override
  Widget build(BuildContext context) => SliverMainAxisGroup(
    slivers: [
      SliverPadding(
        padding: EdgeInsets.fromLTRB(
          context.spacing.lg,
          context.spacing.md,
          context.spacing.lg,
          context.spacing.xs,
        ),
        sliver: SliverToBoxAdapter(
          child: Semantics(
            header: true,
            child: Text(title, style: context.textTheme.titleMedium),
          ),
        ),
      ),
      SliverList.separated(
        itemCount: codes.length,
        separatorBuilder: (context, _) => Divider(
          height: context.strokes.divider,
          thickness: context.strokes.hairline,
          indent: context.spacing.lg + 52,
          endIndent: context.spacing.lg,
        ),
        itemBuilder: (context, index) {
          final code = codes[index];
          return switch ((places[code], comparison.places[code])) {
            (final Place place, final GroupAccess group) => ComparedRow(
              place: place,
              group: group,
              friends: friends,
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    ],
  );
}

/// A country with how the group gets in, and who has to do that: those who have
/// it harder, or everyone. Opens the country.
class ComparedRow extends StatelessWidget {
  /// Creates the row.
  const new({
    required this.place,
    required this.group,
    required this.friends,
    super.key,
  });

  /// The ways in that ask something of somebody, for which it matters of whom.
  static const Set<AccessStatus> _asked = {
    AccessStatus.onArrival,
    AccessStatus.online,
    AccessStatus.embassy,
    AccessStatus.restricted,
  };

  /// Which place.
  final Place place;

  /// How each of you gets in.
  final GroupAccess group;

  /// Whose answers follow yours in [group].
  final NonEmptyList<Friend> friends;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final way = group.together;
    final who = [
      for (final index in group.harderFor)
        if (index == 0)
          l10n.friendsYouInList
        else
          friends.items[index - 1].name.value,
    ];
    final label = group.hasCondition
        ? l10n.statusWithCondition(way.label(l10n))
        : way.label(l10n);
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: () => CountryRoute(code: place.code.value).push<void>(context),
          child: Container(
            constraints: BoxConstraints(minHeight: context.mapTokens.placeRow),
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.lg,
              vertical: context.spacing.smPlus,
            ),
            child: Row(
              spacing: context.spacing.md,
              children: [
                PlaceFlag(place),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: context.spacing.xs,
                    children: [
                      Text(
                        context.placeNames.nameOf(place.code),
                        style: context.textTheme.titleMedium,
                      ),
                      StatusLabel(
                        way,
                        text: switch (who) {
                          [] when _asked.contains(way) => l10n.friendsHarderFor(
                            label,
                            l10n.friendsSameForAll(group.each.length),
                          ),
                          [] => label,
                          [final only] => l10n.friendsHarderFor(label, only),
                          [final first, final second] => l10n.friendsHarderFor(
                            label,
                            joinAnd(l10n, [first, second]),
                          ),
                          [final first, ...final others] =>
                            l10n.friendsHarderFor(
                              label,
                              l10n.friendsOthers(first, others.length),
                            ),
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
