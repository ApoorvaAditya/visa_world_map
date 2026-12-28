import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/summary_row.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What will change, and when. Each day opens a page with its map. A sliver.
class TimelineTab extends StatelessWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) => view.timeline.isEmpty
      ? SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
          sliver: SliverToBoxAdapter(child: Text(_empty(context))),
        )
      : SliverList.separated(
          itemCount: view.timeline.length,
          separatorBuilder: (context, _) => Divider(
            height: 0.5,
            thickness: 0.5,
            indent: context.spacing.lg,
            endIndent: context.spacing.lg,
          ),
          itemBuilder: (context, index) =>
              _Entry(entry: view.timeline[index], today: view.today),
        );

  String _empty(BuildContext context) => view.endedPassport.match(
    () => context.l10n.timelineEmpty,
    (_) => context.l10n.timelineNoPassport,
  );
}

class _Entry extends StatelessWidget {
  const new({required this.entry, required this.today});

  final TimelineEntry entry;
  final CalendarDate today;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SummaryRow(
      leading: LeadingTime(today.timeUntil(entry.date)),
      title: entry.date.label(l10n),
      lines: [
        for (final reason in entry.reasons)
          FactDetail(reason.label(l10n, context.placeNames)),
        for (final line in [
          for (final MapEntry(key: kind, value: changes)
              in entry.changesByKind.entries)
            kind.counted(l10n, changes.length),
          ?entry.note(l10n),
        ])
          Text(line, style: context.textTheme.titleSmall),
      ],
      onTap: switch (entry) {
        AccessChanged(:final date) => () {
          uncoverGlobe(context);
          DayRoute.of(date).push<void>(context).ignore();
        },
        // There is no place to list.
        NothingChanged() || PassportsEnded() => null,
      },
    );
  }
}
