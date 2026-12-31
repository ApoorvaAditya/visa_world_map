import 'dart:math' show max, min;

import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_scrubber.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What has changed and what will, along a line. It opens at today: the past
/// is above, the future below. Each day opens a page with its map.
///
/// Its day stands where other pages have their name. Where there is room, the
/// [TimelineScrubber] stays above the line, which follows it: the last change
/// up to its day comes to the top.
class TimelineTab extends HookWidget {
  /// Creates the tab.
  const new({
    required this.view,
    required this.leading,
    this.notice,
    super.key,
  });

  /// The height a panel needs for the scrubber, a day and the tab bar.
  // not-a-token: when the scrubber can stay, not a size anyone sees
  static const double _roomToPin = 350;

  /// What the map shows.
  final MapView view;

  /// The button that leaves the page. Stands before the day.
  final Widget leading;

  /// Stands between the scrubber and the list: what is wrong, if anything.
  final Widget? notice;

  /// Whether the scrubber can stay above the list and leave the globe in
  /// sight. Does not ask how high the drawer is right now, or the scrubber
  /// would move while the drawer does.
  static bool _pinsScrubber(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).height;
    final panel = drawersStandAside(context)
        ? screen
        : screen * GlassSheet.halfFraction;
    return panel >= _roomToPin * MediaQuery.textScalerOf(context).scale(1);
  }

  @override
  Widget build(BuildContext context) {
    final scroll = useScrollController();
    final today = useMemoized(GlobalKey.new);
    final days = useMemoized(() => <CalendarDate, GlobalKey>{});
    // The day at the top of the list because of the scrubber.
    final followed = useRef<CalendarDate?>(null);
    // The filter over the globe keeps the days that change its places.
    final (:past, :upcoming) = (
      past: view.timeline.past.where(view.showsEntry).toList(),
      upcoming: view.timeline.upcoming.where(view.showsEntry).toList(),
    );
    final keepPlace = _useKeptPlace(scroll, view.filter, [
      for (final entry in past)
        (date: entry.date, row: _keyOf(days, entry.date), isAbove: true),
      (date: view.today, row: today, isAbove: false),
      for (final entry in upcoming)
        (date: entry.date, row: _keyOf(days, entry.date), isAbove: false),
    ]);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : context.mapTokens.scrollToPast;
    void showPast() {
      final target = scroll.position.minScrollExtent;
      if (duration == Duration.zero) {
        scroll.jumpTo(target);
      } else {
        scroll
            .animateTo(target, duration: duration, curve: Curves.easeOutCubic)
            .ignore();
      }
    }

    void follow(CalendarDate day) {
      final stops = [
        for (final entry in past) entry.date,
        view.today,
        for (final entry in upcoming) entry.date,
      ];
      final stop = stops.lastWhere(
        (stop) => !stop.isAfter(day),
        orElse: () => stops.first,
      );
      if (stop == followed.value) return;
      followed.value = stop;
      final row = stop == view.today ? today : days[stop];
      if (row?.currentContext case final row?) {
        Scrollable.ensureVisible(
          row,
          duration: duration,
          curve: Curves.easeOutCubic,
        ).ignore();
      }
    }

    Widget entryOf(
      TimelineEntry entry, {
      bool startsLine = false,
      bool endsLine = false,
    }) => _Entry(
      key: _keyOf(days, entry.date),
      entry: entry,
      today: view.today,
      peak: view.timeline.peak,
      startsLine: startsLine,
      endsLine: endsLine,
    );

    final hasScrubber = view.passports.isNotEmpty;
    final isPinned = hasScrubber && _pinsScrubber(context);
    final scrubber = Padding(
      padding: EdgeInsets.only(bottom: context.spacing.xs),
      child: TimelineScrubber(
        view: view,
        leading: isPinned ? leading : null,
        // It would scroll away from under the finger.
        onMoved: isPinned ? follow : null,
      ),
    );
    final bottom =
        context.mapTokens.tabBarHeight + MediaQuery.paddingOf(context).bottom;
    const center = ValueKey('today');
    Widget list(double height) => CustomScrollView(
      controller: scroll,
      // What stands before this sliver grows upwards from it.
      center: center,
      slivers: [
        // None of the lists is lazy: one would only guess where a day is.
        _KeepsPlace(
          onLayout: (rows) => keepPlace(rows, isAbove: true),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, entry) in past.indexed)
                entryOf(entry, startsLine: index == 0),
            ],
          ),
        ),
        _KeepsPlace(
          key: center,
          onLayout: (rows) => keepPlace(rows, isAbove: false),
          // Today can always come to the top, however little follows it.
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: height),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasScrubber && !isPinned) scrubber,
                _Today(
                  key: today,
                  date: view.today,
                  earlier: past.length,
                  onShowEarlier: showPast,
                  endsLine: upcoming.isEmpty,
                ),
                if (upcoming.isEmpty)
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      context.spacing.lg,
                      context.spacing.sm,
                      context.spacing.lg,
                      0,
                    ),
                    child: Text(
                      view.endedPassport.match(
                        () => context.l10n.timelineEmpty,
                        (_) => context.l10n.timelineNoPassport,
                      ),
                    ),
                  ),
                for (final (index, entry) in upcoming.indexed)
                  if (index < upcoming.length - 1)
                    entryOf(entry)
                  else
                    ConstrainedBox(
                      // Room below the last one, so that it can come to the
                      // top, too.
                      constraints: BoxConstraints(
                        minHeight: isPinned ? max(0, height - bottom) : 0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [entryOf(entry, endsLine: true)],
                      ),
                    ),
                SizedBox(height: bottom),
              ],
            ),
          ),
        ),
      ],
    );
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Cut off while the drawer is lower than this.
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: constraints.maxHeight),
            child: NotificationListener<ScrollMetricsNotification>(
              // The drawer would take it for its list.
              onNotification: (_) => true,
              child: SingleChildScrollView(
                primary: false,
                physics: const NeverScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: context.spacing.sm),
                    if (isPinned)
                      scrubber
                    else
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          context.spacing.lg,
                          0,
                          context.spacing.lg,
                          context.spacing.sm,
                        ),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: leading,
                        ),
                      ),
                    ?notice,
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: NotificationListener<ScrollStartNotification>(
              onNotification: (notification) {
                // A finger moves the list: the next day of the scrubber has
                // to bring it back.
                if (notification.dragDetails != null) followed.value = null;
                return false;
              },
              child: ScrollInk(
                child: LayoutBuilder(
                  builder: (context, constraints) =>
                      list(constraints.maxHeight),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

GlobalKey _keyOf(Map<CalendarDate, GlobalKey> days, CalendarDate day) =>
    days.putIfAbsent(day, GlobalKey.new);

/// A row of the line. Those above today grow upwards from it.
typedef _Stop = ({CalendarDate date, GlobalKey row, bool isAbove});

/// A row, and how far below the top of the list it is.
typedef _Place = ({_Stop stop, double below});

/// Keeps what is in sight in its place when [filter] takes rows away around
/// it, or brings them back. The rows left are [stops], in order.
///
/// The first row in sight that is left stays where it is. When none is, the
/// next day comes to the top. Until someone scrolls, the rows that were in
/// sight at first count, so that a filter that is turned on and off again
/// changes nothing. Returns what each half of the list calls once its rows are
/// laid out, and what it answers is how far to move.
double Function(RenderBox rows, {required bool isAbove}) _useKeptPlace(
  ScrollController scroll,
  Object filter,
  List<_Stop> stops,
) {
  final known = useRef<List<_Stop>>(const []);
  // What was in sight at first, and where that left the list.
  final kept = useRef<({List<_Place> places, double pixels})?>(null);
  final pending = useRef<_Place?>(null);
  final above = useRef<double>(0);
  useEffect(() {
    if (!scroll.hasClients) return null;
    // Rows are still where they were before the filter changed.
    final places = switch (kept.value) {
      final kept? when (kept.pixels - scroll.offset).abs() < 0.5 => kept.places,
      _ => _inSight(known.value, height: scroll.position.viewportDimension),
    };
    final first = places.firstOrNull;
    if (first == null) return null;
    pending.value = places.firstWhere(
      (place) => stops.any((stop) => stop.row == place.stop.row),
      orElse: () => (
        stop: stops.firstWhere(
          (stop) => !stop.date.isBefore(first.stop.date),
          orElse: () => stops.last,
        ),
        below: 0,
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      pending.value = null;
      if (scroll.hasClients) {
        kept.value = (places: places, pixels: scroll.offset);
      }
    });
    return null;
  }, [filter]);
  known.value = stops;
  return (rows, {required isAbove}) {
    // The half above today is laid out first.
    if (isAbove) above.value = rows.size.height;
    final wanted = pending.value;
    if (wanted == null || wanted.stop.isAbove != isAbove) return 0;
    final top = _topOf(wanted.stop, inside: rows);
    if (top == null) return 0;
    pending.value = null;
    final start = isAbove ? top - rows.size.height : top;
    // Not past either end, or the list would spring back.
    final end = isAbove
        ? 0
        : max<double>(0, rows.size.height - scroll.position.viewportDimension);
    final target = max(-above.value, min(start - wanted.below, end));
    final move = target - scroll.offset;
    // The half above today is laid out upside down.
    return isAbove ? -move : move;
  };
}

/// Those of [stops] that are in sight in a list of this [height].
List<_Place> _inSight(List<_Stop> stops, {required double height}) => [
  for (final stop in stops)
    if (stop.row.currentContext?.findRenderObject() case final RenderBox row)
      if (row
              .localToGlobal(
                Offset.zero,
                ancestor: RenderAbstractViewport.of(row),
              )
              .dy
          case final below when below < height && below + row.size.height > 0.5)
        (stop: stop, below: below),
];

/// How far below the top of [inside] the row of [stop] starts.
double? _topOf(_Stop stop, {required RenderBox inside}) =>
    switch (stop.row.currentContext?.findRenderObject()) {
      final RenderBox row => MatrixUtils.transformPoint(
        row.getTransformTo(inside),
        Offset.zero,
      ).dy,
      _ => null,
    };

/// A box in the list that can move the list while it is laid out, before
/// anyone sees it in the wrong place.
class _KeepsPlace extends SliverToBoxAdapter {
  const new({required this.onLayout, super.child, super.key});

  /// Gets the box when it has been laid out and says how far to move the list.
  final double Function(RenderBox rows) onLayout;

  @override
  RenderSliverToBoxAdapter createRenderObject(BuildContext context) =>
      _RenderKeepsPlace(onLayout);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderKeepsPlace renderObject,
  ) => renderObject.onLayout = onLayout;
}

class _RenderKeepsPlace extends RenderSliverToBoxAdapter {
  new(this.onLayout);

  double Function(RenderBox rows) onLayout;

  @override
  void performLayout() {
    super.performLayout();
    if (child case final rows?) {
      final move = onLayout(rows);
      if (move != 0) geometry = SliverGeometry(scrollOffsetCorrection: move);
    }
  }
}

/// Something on the line, with a dot next to the first row of [child].
class _OnLine extends StatelessWidget {
  const new({
    required this.dot,
    required this.dotTop,
    required this.child,
    this.startsLine = false,
    this.endsLine = false,
  });

  final Widget dot;

  /// Where the middle of the dot is.
  final double dotTop;
  final bool startsLine;
  final bool endsLine;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Room for the line and the dots.
    final width = context.mapTokens.timelineDot;
    final line = context.mapTokens.boldStroke;
    return Stack(
      children: [
        PositionedDirectional(
          start: context.spacing.lg + (width - line) / 2,
          width: line,
          top: startsLine ? dotTop : 0,
          // The last one leaves nothing below its dot.
          bottom: endsLine ? null : 0,
          height: endsLine ? dotTop : null,
          child: ColoredBox(color: context.colorScheme.outline),
        ),
        PositionedDirectional(
          start: context.spacing.lg,
          top: dotTop - width / 2,
          child: SizedBox.square(
            dimension: width,
            child: Center(child: dot),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: context.spacing.lg + width + context.spacing.md,
            end: context.spacing.lg,
          ),
          child: child,
        ),
      ],
    );
  }
}

/// The middle of the first line of text in [style], [top] pixels down.
double _middleOf(BuildContext context, TextStyle? style, double top) =>
    top +
    MediaQuery.textScalerOf(context).scale(style?.fontSize ?? 14) *
        (style?.height ?? 1.2) /
        2;

/// Where the past ends and the future begins.
class _Today extends StatelessWidget {
  const new({
    required this.date,
    required this.earlier,
    required this.onShowEarlier,
    required this.endsLine,
    super.key,
  });

  final CalendarDate date;

  /// How many days are above.
  final int earlier;
  final VoidCallback onShowEarlier;
  final bool endsLine;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final style = context.textTheme.titleMedium;
    final padding = context.spacing.smPlus;
    return _OnLine(
      dotTop: _middleOf(context, style, padding),
      startsLine: earlier == 0,
      endsLine: endsLine,
      dot: DecoratedBox(
        decoration: ShapeDecoration(
          shape: const CircleBorder(),
          color: scheme.primary,
        ),
        child: SizedBox.square(dimension: context.mapTokens.timelineDot),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: padding),
            child: Semantics(
              header: true,
              child: Text(l10n.timelineToday(date.label(l10n)), style: style),
            ),
          ),
          if (earlier > 0)
            Semantics(
              button: true,
              child: InkWell(
                onTap: onShowEarlier,
                customBorder: const StadiumBorder(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: context.sizes.control),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.xs,
                      vertical: padding,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: context.mapTokens.tightGap,
                      children: [
                        Icon(
                          AppIcons.up.of(context),
                          size: context.mapTokens.smallIcon,
                          color: scheme.onSurfaceVariant,
                        ),
                        Flexible(
                          child: Text(
                            l10n.timelineEarlier(earlier),
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Entry extends StatelessWidget {
  const new({
    required this.entry,
    required this.today,
    required this.peak,
    this.startsLine = false,
    this.endsLine = false,
    super.key,
  });

  final TimelineEntry entry;
  final CalendarDate today;

  /// The best day of the timeline, which may be this one.
  final Option<AccessPeak> peak;
  final bool startsLine;
  final bool endsLine;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final isPast = entry.isPastOn(today);
    final titleStyle = context.textTheme.titleLarge;
    final open = switch (entry) {
      AccessChanged(:final date) || AccessBegan(:final date) => () {
        uncoverGlobe(context);
        DayRoute.of(date).push<void>(context).ignore();
      },
      // There is no place to list.
      NothingChanged() || NothingToCompare() || PassportsEnded() => null,
    };
    return MergeSemantics(
      child: Semantics(
        button: open != null,
        child: InkWell(
          onTap: open,
          child: _OnLine(
            dotTop: _middleOf(context, titleStyle, context.spacing.md),
            startsLine: startsLine,
            endsLine: endsLine,
            dot: DecoratedBox(
              decoration: ShapeDecoration(
                shape: CircleBorder(
                  side: BorderSide(
                    color: isPast ? scheme.outline : scheme.primary,
                    width: context.mapTokens.boldStroke,
                  ),
                ),
                color: scheme.surface,
              ),
              child: SizedBox.square(dimension: context.mapTokens.statusDot),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.md),
              child: Row(
                spacing: context.spacing.md,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: context.spacing.xs,
                      children: [
                        Text(entry.date.label(l10n), style: titleStyle),
                        if (peak case Some(value: final peak)
                            when peak.date == entry.date)
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: context.spacing.xs,
                            ),
                            child: _PeakBadge(peak),
                          ),
                        Text(
                          entry.distance(l10n, today),
                          style: context.textTheme.bodyMedium,
                        ),
                        for (final reason in entry.reasonLabels(
                          l10n,
                          context.placeNames,
                          isPast: isPast,
                        ))
                          FactDetail(reason),
                        for (final line in [
                          for (final MapEntry(key: kind, value: changes)
                              in entry.changesByKind.entries)
                            kind.counted(l10n, changes.length, isPast: isPast),
                          ?entry.note(l10n, isPast: isPast),
                        ])
                          Text(line, style: context.textTheme.titleSmall),
                      ],
                    ),
                  ),
                  if (open != null)
                    Icon(
                      AppIcons.forward.of(context),
                      size: context.mapTokens.smallIcon,
                      color: scheme.onSurfaceVariant,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Marks the day from which you can go to more places than on any other.
class _PeakBadge extends StatelessWidget {
  const new(this.peak);

  final AccessPeak peak;

  @override
  Widget build(BuildContext context) {
    final color = context.colorScheme.onPrimary;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          shape: const StadiumBorder(),
          color: context.colorScheme.primary,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.mapTokens.badgePadding,
            vertical: context.spacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: context.mapTokens.tightGap,
            children: [
              Icon(
                AppIcons.best.of(context),
                size: context.mapTokens.badgeIcon,
                color: color,
              ),
              Flexible(
                child: Text(
                  context.l10n.timelinePeak(peak.places),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
