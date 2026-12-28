import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/issuer_flag.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Which visa to get for a country: its own, or one that opens others on the
/// way. Each has a part of its own, and the best one comes first. Only for a
/// comparison that `isWorthSaying`.
class VisaComparisonCard extends StatelessWidget {
  /// Creates the card.
  const new(this.comparison, {required this.catalog, super.key});

  /// What to compare.
  final VisaComparison comparison;

  /// Knows the flags.
  final VisaCatalog catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final place = comparison.place;
    final options = comparison.options;
    return FactCard(
      title: l10n.compareTitle,
      children: [
        if (comparison.own case Some(value: final own)
            when comparison.others.isEmpty)
          Text(
            l10n.compareOwnOnly(
              context.placeNames.nameOf(place),
              own.newBesides(place),
            ),
            style: context.textTheme.bodyLarge,
          )
        else
          for (final idea in options)
            _Choice(
              idea: idea,
              place: place,
              catalog: catalog,
              isBest: options.length > 1 && idea == options.first,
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

/// A visa to get: what it does here, how to get it, and what else it is good
/// for.
class _Choice extends StatelessWidget {
  const new({
    required this.idea,
    required this.place,
    required this.catalog,
    required this.isBest,
  });

  static const double _flag = 24;

  final VisaIdea idea;
  final PlaceCode place;
  final VisaCatalog catalog;
  final bool isBest;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final besides = idea.newBesides(place);
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          Row(
            spacing: 12,
            children: [
              IssuerFlag(idea.issuer, catalog: catalog, size: _flag),
              Expanded(
                child: Wrap(
                  spacing: context.spacing.sm,
                  runSpacing: context.spacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      idea.issuer.visaLabel(l10n, context.placeNames),
                      style: context.textTheme.titleMedium,
                    ),
                    if (isBest) const _BestMark(),
                  ],
                ),
              ),
            ],
          ),
          // Everything about this visa lies under its name, not its flag.
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: Flag.widthOf(_flag) + 12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.xs,
              children: [
                if (_termsOf(idea, place) case Some(value: final terms))
                  _TermsView(terms),
                FactDetail(idea.application.label(l10n)),
                if (besides > 0) FactDetail(l10n.compareBesides(besides)),
              ],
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
