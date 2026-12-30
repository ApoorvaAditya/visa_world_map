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
/// way. Each has a part of its own, marked if it is the easiest or opens the
/// most. Only for a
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
          for (final idea in comparison.options)
            _Choice(
              idea: idea,
              place: place,
              catalog: catalog,
              marks: [
                if (comparison.easiest == Some(idea)) l10n.compareEasiest,
                if (comparison.opensMost == Some(idea)) l10n.compareOpensMost,
              ],
            ),
      ],
    );
  }
}

/// How a visa that you do not have yet would let you in.
class _WithIt extends StatelessWidget {
  const new(this.way);

  final AccessWay way;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.xs,
      children: [
        StatusLabel(
          way.status,
          text: l10n.compareEntry(
            [way.label(l10n), ?way.stay.toNullable()?.label(l10n)].join(', '),
          ),
        ),
        if (way.requiredValidity(l10n) case final String validity)
          FactDetail(validity),
        if (way.condition case Some(value: final condition))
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
    required this.marks,
  });

  final VisaIdea idea;
  final PlaceCode place;
  final VisaCatalog catalog;

  /// What it is the best at.
  final List<String> marks;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final besides = idea.newBesides(place);
    final flag = context.mapTokens.flagSmall;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          Row(
            spacing: context.spacing.smPlus,
            children: [
              IssuerFlag(idea.issuer, catalog: catalog, size: flag),
              Expanded(
                child: Text(
                  idea.kind.label(idea.issuer, l10n, context.placeNames),
                  style: context.textTheme.titleMedium,
                ),
              ),
            ],
          ),
          // Everything about this visa lies under its name, not its flag.
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: Flag.widthOf(flag) + context.spacing.smPlus,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.xs,
              children: [
                // On a line of their own, so that they are in the same place
                // however long the name is.
                if (marks.isNotEmpty)
                  Wrap(
                    spacing: context.spacing.sm,
                    runSpacing: context.spacing.xs,
                    children: [for (final mark in marks) _Mark(mark)],
                  ),
                if (idea.changeOf(place).flatMap((change) => change.after.best)
                    case Some(value: final way))
                  _WithIt(way),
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

class _Mark extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      shape: const StadiumBorder(),
      color: context.colorScheme.onSurface,
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.sm,
        vertical: context.spacing.xxs,
      ),
      child: Text(
        text,
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colorScheme.surface,
        ),
      ),
    ),
  );
}
