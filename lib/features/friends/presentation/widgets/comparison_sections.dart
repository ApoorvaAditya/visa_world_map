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
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The numbers of a comparison, and the places of each kind. A sliver.
class ComparisonSections extends HookWidget {
  /// Creates the sliver.
  const new({
    required this.friend,
    required this.view,
    required this.comparison,
    super.key,
  });

  /// Who you are compared with.
  final Friend friend;

  /// What the map shows.
  final MapView view;

  /// Your answers next to the friend's.
  final AccessComparison comparison;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final name = friend.name.value;
    final yours = standingOf(view.documents, view.today, view.catalog);
    final theirs = standingOf(friend.documents.items, view.today, view.catalog);
    // Numbers and lists of somebody the app knows too little about would
    // claim that they cannot go where nobody knows.
    final isComparable = yours == Standing.ready && theirs == Standing.ready;
    final sorted = useMemoized(
      () => {
        for (final reach in Reach.values)
          reach: names.sorted(comparison.of(reach)),
      },
      [comparison, names],
    );
    final numbers = [
      if (yours == Standing.ready)
        LeadingNumber(
          comparison.yours,
          caption: l10n.friendsYou,
          semanticLabel: l10n.friendsYouReach(comparison.yours),
        ),
      if (theirs == Standing.ready)
        LeadingNumber(
          comparison.theirs,
          caption: name,
          semanticLabel: l10n.friendsTheyReach(name, comparison.theirs),
        ),
      if (isComparable)
        LeadingNumber(
          comparison.together,
          caption: l10n.friendsTogether,
          semanticLabel: l10n.friendsBothReach(comparison.together),
        ),
    ];
    final notes = [
      ?switch (yours) {
        Standing.ready => null,
        Standing.noPassport => l10n.friendsYouNoPassport,
        Standing.passportNotValid => l10n.friendsYouPassportNotValid,
        Standing.noRules => l10n.friendsYouNoRules,
      },
      ?switch (theirs) {
        Standing.ready => null,
        Standing.noPassport => l10n.friendsTheyNoPassport(name),
        Standing.passportNotValid => l10n.friendsTheyPassportNotValid(name),
        Standing.noRules => l10n.friendsTheyNoRules(name),
      },
    ];
    return SliverMainAxisGroup(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
          sliver: SliverToBoxAdapter(
            child: FactCard(
              children: [
                if (numbers.isNotEmpty)
                  Flex(
                    direction: context.hasLargeText
                        ? Axis.vertical
                        : Axis.horizontal,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: context.spacing.sm,
                    children: [
                      for (final number in numbers)
                        if (context.hasLargeText)
                          number
                        else
                          Expanded(child: number),
                    ],
                  ),
                for (final note in notes) FactDetail(note),
              ],
            ),
          ),
        ),
        if (isComparable)
          for (final (reach, title) in [
            (Reach.onlyYou, l10n.friendsOnlyYou),
            (Reach.onlyFriend, l10n.friendsOnlyThem(name)),
            (Reach.both, l10n.friendsBoth),
            (Reach.neither, l10n.friendsNeither),
          ])
            if (sorted[reach] case final codes? when codes.isNotEmpty)
              _Section(
                title: l10n.filterWithCount(title, codes.length),
                codes: codes,
                places: view.catalog.places,
                comparison: comparison,
                name: name,
              ),
      ],
    );
  }
}

/// The places of one kind, built as they come into sight.
class _Section extends StatelessWidget {
  const new({
    required this.title,
    required this.codes,
    required this.places,
    required this.comparison,
    required this.name,
  });

  final String title;
  final List<PlaceCode> codes;
  final IMap<PlaceCode, Place> places;
  final AccessComparison comparison;

  /// Of the friend.
  final String name;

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
            (final Place place, final PairedAccess pair) => ComparedRow(
              place: place,
              pair: pair,
              name: name,
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    ],
  );
}

/// A country with how each of you gets in. Opens the country.
class ComparedRow extends StatelessWidget {
  /// Creates the row.
  const new({
    required this.place,
    required this.pair,
    required this.name,
    super.key,
  });

  /// Which place.
  final Place place;

  /// How each of you gets in.
  final PairedAccess pair;

  /// Of the friend.
  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String words(PlaceAccess access) => access.hasCondition
        ? l10n.statusWithCondition(access.status.label(l10n))
        : access.status.label(l10n);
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
                        pair.yours.status,
                        text: l10n.friendsYouStatus(words(pair.yours)),
                      ),
                      StatusLabel(
                        pair.theirs.status,
                        text: l10n.friendsTheirStatus(name, words(pair.theirs)),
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
