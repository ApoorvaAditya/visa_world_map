import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A slider along the days of the timeline. While it moves, it counts the
/// places of the day under it; when it is let go, the globe shows that day.
class TimelineScrubber extends HookWidget {
  /// Creates the slider.
  const new({required this.view, this.onMoved, super.key});

  /// The furthest it goes from today, either way.
  static const int maxDays = 3 * 365;

  /// The least it goes from today, either way.
  static const int minDays = 365;

  /// What the map shows.
  final MapView view;

  /// Called with every day it comes to, also while a finger is on it.
  final ValueChanged<CalendarDate>? onMoved;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final today = view.today;
    final overlay = MapOverlay.maybeOf(context);
    final date = useState(
      overlay?.preview.value.getOrElse(() => today) ?? today,
    );
    final events = [
      for (final entry in [...view.timeline.past, ...view.timeline.upcoming])
        if (entry.placeChanges.isNotEmpty) entry.date,
    ];
    final (start, end) = _rangeOf(today, events);
    final length = start.daysUntil(end);
    final later = useMemoized(
      () => date.value == today ? view.access : view.accessLater(date.value),
      [view, date.value],
    );
    // After this frame: the filter was built before the drawer.
    useEffect(() {
      changeMapOverlay(
        context,
        (overlay) => overlay.counted.value = Some(later),
      );
      return null;
    }, [later]);
    final reachable = later.values
        .where((answer) => answer.status.isReachable)
        .length;
    final total = later.values
        .where((answer) => AccessStatus.shown.contains(answer.status.group))
        .length;
    final difference = reachable - view.reachable;
    void move(CalendarDate day) {
      date.value = day;
      onMoved?.call(day);
    }

    void show(CalendarDate day) {
      move(day);
      overlay?.preview.value = day == today ? const None() : Some(day);
    }

    // Where a screen reader stops: today, the ends and every day in between
    // on which something changes.
    final stops = [
      start,
      for (final event in events)
        if (event.isAfter(start) && event.isBefore(end)) event,
      if (today.isAfter(start) && today.isBefore(end)) today,
      end,
    ]..sort((a, b) => a.compareTo(b));
    CalendarDate stepAfter(CalendarDate day) =>
        stops.firstWhere((stop) => stop.isAfter(day), orElse: () => end);
    CalendarDate stepBefore(CalendarDate day) =>
        stops.lastWhere((stop) => stop.isBefore(day), orElse: () => start);

    double fractionOf(CalendarDate day) =>
        length == 0 ? 0 : start.daysUntil(day) / length;
    final years = DateFormat.y(l10n.localeName);
    final caption = context.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    Widget yearOf(CalendarDate day) =>
        ExcludeSemantics(child: Text(years.format(day.local), style: caption));
    final tokens = context.mapTokens;
    return Material(
      color: scheme.surfaceContainerHigh,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(tokens.roundedCard),
      ),
      child: Padding(
        // Low, so that the list below it stays in sight.
        padding: EdgeInsets.fromLTRB(
          context.spacing.md,
          context.spacing.sm,
          context.spacing.md,
          context.spacing.xs,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.spacing.sm,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: tokens.compactControl),
              child: Row(
                spacing: context.spacing.sm,
                children: [
                  Expanded(
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: context.spacing.sm,
                      children: [
                        Text(
                          date.value.label(l10n),
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          switch (date.value) {
                            final day when day == today => l10n.scrubberIsToday,
                            final day when day.isBefore(today) =>
                              day.timeUntil(today).ago(l10n),
                            final day => today.timeUntil(day).ahead(l10n),
                          },
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (date.value != today)
                    DrawerIconButton(
                      icon: AppIcons.today,
                      label: l10n.scrubberToday,
                      onPressed: () => show(today),
                    ),
                ],
              ),
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: context.spacing.sm,
              runSpacing: context.spacing.xs,
              children: [
                // Said again when the day changes.
                Semantics(
                  liveRegion: true,
                  child: Text(
                    l10n.scrubberPlaces(reachable, total),
                    style: context.textTheme.titleMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                DecoratedBox(
                  decoration: ShapeDecoration(
                    shape: const StadiumBorder(),
                    color: scheme.surfaceContainerHighest,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.sm + 4,
                      vertical: context.spacing.xs,
                    ),
                    child: Text(switch (difference) {
                      > 0 => l10n.scrubberMore(difference),
                      < 0 => l10n.scrubberFewer(-difference),
                      _ => l10n.scrubberSame,
                    }, style: context.textTheme.labelLarge),
                  ),
                ),
              ],
            ),
            AccessBar(view: view, access: later),
            Row(
              children: [
                yearOf(start),
                Expanded(
                  child: KeepsDrags(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final inset = context.spacing.smPlus;
                        final track = constraints.maxWidth - inset * 2;
                        return SizedBox(
                          height: tokens.scrubberHeight,
                          child: Stack(
                            children: [
                              // The days on which something changes.
                              for (final event in events)
                                if (!event.isBefore(start) &&
                                    !event.isAfter(end))
                                  PositionedDirectional(
                                    start:
                                        inset +
                                        track * fractionOf(event) -
                                        tokens.eventDot / 2,
                                    top: 36,
                                    child: ExcludeSemantics(
                                      child: DecoratedBox(
                                        decoration: ShapeDecoration(
                                          shape: const CircleBorder(),
                                          color: event.isAfter(today)
                                              ? scheme.primary
                                              : scheme.outline,
                                        ),
                                        child: SizedBox.square(
                                          dimension: tokens.eventDot,
                                        ),
                                      ),
                                    ),
                                  ),
                              PositionedDirectional(
                                start:
                                    inset +
                                    track * fractionOf(today) -
                                    tokens.boldStroke / 2,
                                top: 32,
                                child: ExcludeSemantics(
                                  child: ColoredBox(
                                    color: scheme.onSurfaceVariant,
                                    child: SizedBox(
                                      width: tokens.boldStroke,
                                      height: tokens.todayMark,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                // A screen reader steps from one day on which
                                // something changes to the next; the slider's
                                // own steps are a tenth of its length.
                                child: Semantics(
                                  container: true,
                                  slider: true,
                                  label: l10n.scrubberLabel,
                                  value: date.value.label(l10n),
                                  increasedValue: stepAfter(date.value)
                                      .label(l10n),
                                  decreasedValue: stepBefore(date.value)
                                      .label(l10n),
                                  onIncrease: () => show(stepAfter(date.value)),
                                  onDecrease: () =>
                                      show(stepBefore(date.value)),
                                  child: ExcludeSemantics(
                                    child: SliderTheme(
                                      data: SliderTheme.of(context).copyWith(
                                        trackHeight: 4,
                                        activeTrackColor: scheme.outlineVariant,
                                        inactiveTrackColor:
                                            scheme.outlineVariant,
                                        thumbColor: scheme.onSurface,
                                      ),
                                      child: Slider(
                                        value: start
                                            .daysUntil(date.value)
                                            .clamp(0, length)
                                            .toDouble(),
                                        max: length.toDouble(),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: inset,
                                        ),
                                        onChanged: (value) =>
                                            move(start.addDays(value.round())),
                                        onChangeEnd: (value) =>
                                            show(start.addDays(value.round())),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                yearOf(end),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// The first and the last day: at least a year either way from [today],
  /// more to reach the [events], but never more than three.
  static (CalendarDate, CalendarDate) _rangeOf(
    CalendarDate today,
    List<CalendarDate> events,
  ) {
    var start = today.addDays(-minDays);
    var end = today.addDays(minDays);
    for (final event in events) {
      if (event.isBefore(start)) start = event;
      if (event.isAfter(end)) end = event;
    }
    final earliest = today.addDays(-maxDays);
    final latest = today.addDays(maxDays);
    return (
      start.isBefore(earliest) ? earliest : start,
      end.isAfter(latest) ? latest : end,
    );
  }
}
