import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Which visa to get for a country: its own, or one that opens others on the
/// way. The best one comes first.
///
/// Every line adds a fact. Visas that let you in on the same terms share the
/// lines about them. Only for a comparison that `isWorthSaying`.
class VisaComparisonCard extends StatelessWidget {
  /// Creates the card.
  const new(this.comparison, {super.key});

  /// What to compare.
  final VisaComparison comparison;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final place = comparison.place;
    final options = comparison.options;
    // Sets of terms are in the order of the first visa that has them.
    final byTerms = <Option<_Terms>, List<VisaIdea>>{};
    for (final idea in options) {
      byTerms.putIfAbsent(_termsOf(idea, place), () => []).add(idea);
    }
    return FactCard(
      title: l10n.compareTitle,
      children: [
        if (comparison.own case Some(value: final own)
            when comparison.others.isEmpty)
          Text(
            l10n.compareOwnOnly(own.newBesides(place)),
            style: context.textTheme.bodyLarge,
          )
        else
          for (final MapEntry(key: terms, value: ideas) in byTerms.entries)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.md,
              children: [
                if (terms case Some(value: final terms)) _TermsView(terms),
                for (final idea in ideas)
                  _Choice(
                    idea: idea,
                    comparison: comparison,
                    isBest: options.length > 1 && idea == options.first,
                  ),
              ],
            ),
      ],
    );
  }
}

/// How a visa of another country lets you in.
typedef _Terms = ({EntryOption option, RequiredValidity validity});

/// `None` for a visa that is for [place] itself: the page already says so.
Option<_Terms> _termsOf(VisaIdea idea, PlaceCode place) => idea
    .changeOf(place)
    .flatMap((change) => change.after.best)
    .flatMap(
      (way) => switch (way) {
        PerkWay(:final perk) => Some((
          option: perk.option,
          validity: perk.validity,
        )),
        HomeWay() || CoveredWay() || RuleWay() => const None(),
      },
    );

class _TermsView extends StatelessWidget {
  const new(this.terms);

  final _Terms terms;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final option = terms.option;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.xs,
      children: [
        StatusLabel(
          option.type.status,
          text: l10n.compareEntry(
            [
              option.type.label(l10n),
              ?option.stay.toNullable()?.label(l10n),
            ].join(', '),
          ),
        ),
        if (terms.validity.label(l10n) case final String validity)
          FactDetail(validity),
        if (option.condition case Some(value: final condition))
          FactCondition(condition),
      ],
    );
  }
}

/// A visa to get, how, and what else it is good for.
class _Choice extends StatelessWidget {
  const new({
    required this.idea,
    required this.comparison,
    required this.isBest,
  });

  final VisaIdea idea;
  final VisaComparison comparison;
  final bool isBest;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.xs,
        children: [
          Wrap(
            spacing: context.spacing.sm,
            runSpacing: context.spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                comparison.own == Some(idea)
                    ? l10n.compareOwnTitle
                    : idea.issuer.visaLabel(l10n, context.placeNames),
                style: context.textTheme.titleMedium,
              ),
              if (isBest) const _BestMark(),
            ],
          ),
          FactDetail(
            l10n.compareBesides(
              idea.application.shortLabel(l10n),
              idea.newBesides(comparison.place),
            ),
          ),
        ],
      ),
    );
  }
}

class _BestMark extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      shape: const StadiumBorder(),
      color: context.colorScheme.onSurface,
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.sm,
        vertical: 2,
      ),
      child: Text(
        context.l10n.compareBest,
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colorScheme.surface,
        ),
      ),
    ),
  );
}
