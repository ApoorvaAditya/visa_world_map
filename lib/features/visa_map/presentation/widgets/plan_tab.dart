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

/// Which visa to get next: those that open the most come first. A sliver.
class PlanTab extends HookWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ideas = useMemoized(
      () => visasToPlan(view),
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
                height: 0.5,
                thickness: 0.5,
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

  final VisaIdea idea;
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
      leading: IssuerFlag(idea.issuer, catalog: catalog, size: 32),
      title: idea.issuer.visaLabel(l10n, names),
      lines: [
        FactDetail(idea.application.label(l10n)),
        _AlsoOpens([
          for (final change in countries.followedBy(territories))
            names.nameOf(change.place),
        ]),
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

/// Names as many of [places] as fit on two lines, and says whether there are
/// more.
class _AlsoOpens extends StatelessWidget {
  const new(this.places);

  static const int _lines = 2;

  final List<String> places;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = DefaultTextStyle.of(context).style
        .merge(context.textTheme.bodyMedium);
    String naming(List<String> some) => l10n.planAlsoOpens(
      some.length < places.length
          ? l10n.listMore(some.join(', '))
          : some.join(', '),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        bool fits(String text) {
          final painter = TextPainter(
            text: TextSpan(text: text, style: style),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            locale: Localizations.localeOf(context),
            maxLines: _lines,
          )..layout(maxWidth: constraints.maxWidth);
          final fits = !painter.didExceedMaxLines;
          painter.dispose();
          return fits;
        }

        // A long name gives way to shorter ones after it.
        final named = <String>[];
        for (final place in places) {
          if (fits(naming([...named, place]))) named.add(place);
        }
        return FactDetail(
          naming(named.isEmpty ? places.take(1).toList() : named),
          maxLines: _lines,
        );
      },
    );
  }
}
