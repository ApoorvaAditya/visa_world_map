import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_date_picker.dart';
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

/// The day of the timeline, and a slider along all of its days. The map is the
/// answer: while the slider moves, the globe shows the day under it, and the
/// bar and the filter count its places. A tap on the day picks one by its date.
class TimelineScrubber extends HookWidget {
  /// Creates the slider.
  const new({required this.view, this.trailing, this.onMoved, super.key});

  /// The least it goes from today, either way.
  static const int minDays = 365;

  /// How close to a day on which something happens the slider jumps to it, as a
  /// part of its length. Years can lie under a few pixels, and nothing changes
  /// on the days in between.
  // not-a-token: a share of the slider, not a size
  static const double _catches = 0.015;

  /// What the map shows.
  final MapView view;

  /// Stands at the end of the line with the day.
  final Widget? trailing;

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
        entry.date,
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
    void show(CalendarDate day) {
      date.value = day;
      onMoved?.call(day);
      overlay?.preview.value = day == today ? const None() : Some(day);
    }

    // Where a screen reader stops: today, the ends and every day in between
    // on which something happens.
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
    CalendarDate dayAt(double value) {
      int distanceTo(CalendarDate day) =>
          (start.daysUntil(day) - value).round().abs();
      final day = start.addDays(value.round());
      final near = [
        ...events,
        today,
      ].reduce((a, b) => distanceTo(b) < distanceTo(a) ? b : a);
      return distanceTo(near) <= length * _catches ? near : day;
    }

    final years = DateFormat.y(l10n.localeName);
    final caption = context.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final distance = switch (date.value) {
      final day when day == today => l10n.scrubberIsToday,
      final day when day.isBefore(today) => day.timeUntil(today).ago(l10n),
      final day => today.timeUntil(day).ahead(l10n),
    };
    Future<void> pick() async {
      final picked = await pickDate(
        context,
        title: l10n.scrubberLabel,
        initialDate: date.value.local,
        firstDate: start.local,
        lastDate: end.local,
      );
      if (picked != null && context.mounted) show(CalendarDate.of(picked));
    }

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: context.spacing.xs,
          children: [
            Flexible(
              child: Semantics(
                header: true,
                child: Text(
                  date.value.label(l10n),
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
            Icon(
              AppIcons.choose.of(context),
              size: context.sizes.iconMd,
              color: scheme.onSurfaceVariant,
            ),
          ],
        ),
        // Said again when the day changes, with what the filter over the globe
        // shows of it.
        Semantics(
          liveRegion: true,
          child: Text(
            distance,
            semanticsLabel: [
              distance,
              if (total > 0) l10n.scrubberPlaces(reachable, total),
            ].join(', '),
            style: context.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
    final tokens = context.mapTokens;
    final hidden = scheme.surface.withValues(alpha: 0);
    // The track starts in line with the text, not the room around the thumb.
    final inset = context.spacing.smPlus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: context.spacing.lg,
            // In line with the crosses of other drawers.
            end: context.spacing.md,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.textScalerOf(context)
                  .scale(context.sizes.row),
            ),
            child: Row(
              spacing: context.spacing.sm,
              children: [
                Expanded(
                  // On lines that keep their height, or the slider would jump
                  // from one day to the next.
                  child: Semantics(
                    container: true,
                    explicitChildNodes: true,
                    button: true,
                    label: l10n.scrubberPick,
                    onTap: pick,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      excludeFromSemantics: true,
                      onTap: pick,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: context.sizes.row,
                        ),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          heightFactor: 1,
                          child: context.hasLargeText
                              ? heading
                              : FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: heading,
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (date.value != today)
                  DrawerIconButton(
                    icon: AppIcons.today,
                    label: l10n.scrubberToday,
                    onPressed: () => show(today),
                  ),
                ?trailing,
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            context.spacing.lg,
            context.spacing.smPlus,
            context.spacing.lg,
            0,
          ),
          child: AccessBar(
            countOf: (status) => view.countOf(status, on: later),
            filter: view.filter,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.lg - inset),
          child: KeepsDrags(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final track = constraints.maxWidth - inset * 2;
                Widget mark(CalendarDate day, Size size, Color color) =>
                    PositionedDirectional(
                      start: inset + track * fractionOf(day) - size.width / 2,
                      top: (tokens.scrubberHeight - size.height) / 2,
                      child: DecoratedBox(
                        decoration: ShapeDecoration(
                          shape: const StadiumBorder(),
                          color: color,
                        ),
                        child: SizedBox.fromSize(size: size),
                      ),
                    );
                return Stack(
                  children: [
                    // Below the ends of the track, and as high as large text
                    // wants to be.
                    ExcludeSemantics(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          inset,
                          tokens.scrubberHeight / 2 + inset,
                          inset,
                          0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            for (final day in [start, end])
                              Text(years.format(day.local), style: caption),
                          ],
                        ),
                      ),
                    ),
                    mark(
                      today,
                      Size(tokens.boldStroke, tokens.todayMark),
                      scheme.onSurfaceVariant,
                    ),
                    PositionedDirectional(
                      start: inset,
                      end: inset,
                      top: (tokens.scrubberHeight - tokens.boldStroke) / 2,
                      height: tokens.boldStroke,
                      child: ColoredBox(color: scheme.outlineVariant),
                    ),
                    // The days on which something happens.
                    for (final event in events)
                      mark(
                        event,
                        Size.square(tokens.eventDot),
                        event.isAfter(today) ? scheme.primary : scheme.outline,
                      ),
                    // A screen reader steps from one day on which something
                    // happens to the next; the slider's own steps are a tenth
                    // of its length.
                    Semantics(
                      container: true,
                      slider: true,
                      label: l10n.scrubberLabel,
                      value: date.value.label(l10n),
                      increasedValue: stepAfter(date.value).label(l10n),
                      decreasedValue: stepBefore(date.value).label(l10n),
                      onIncrease: () => show(stepAfter(date.value)),
                      onDecrease: () => show(stepBefore(date.value)),
                      child: ExcludeSemantics(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            // The track is below the days.
                            activeTrackColor: hidden,
                            inactiveTrackColor: hidden,
                            thumbColor: scheme.onSurface,
                            // Room for the thumb beyond the ends of the track.
                            // As padding it would not feel a finger.
                            overlayShape: RoundSliderOverlayShape(
                              overlayRadius: inset,
                            ),
                          ),
                          child: SizedBox(
                            height: tokens.scrubberHeight,
                            child: Slider(
                              value: start
                                  .daysUntil(date.value)
                                  .clamp(0, length)
                                  .toDouble(),
                              max: length.toDouble(),
                              onChanged: (value) => show(dayAt(value)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /// The first and the last day: from the first of the [events] to the last,
  /// and at least a year either way from [today].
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
    return (start, end);
  }
}
