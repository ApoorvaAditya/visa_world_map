import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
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
class TimelineTab extends HookWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final scroll = useScrollController();
    // The filter over the globe keeps the days that change its places.
    final (:past, :upcoming) = (
      past: view.timeline.past.where(view.showsEntry).toList(),
      upcoming: view.timeline.upcoming.where(view.showsEntry).toList(),
    );
    void showPast() {
      final target = scroll.position.minScrollExtent;
      if (MediaQuery.disableAnimationsOf(context)) {
        scroll.jumpTo(target);
      } else {
        scroll
            .animateTo(
              target,
              duration: context.mapTokens.scrollToPast,
              curve: Curves.easeOutCubic,
            )
            .ignore();
      }
    }

    const today = ValueKey('today');
    return ScrollInk(
      child: CustomScrollView(
        controller: scroll,
        // What stands before this sliver grows upwards from it.
        center: today,
        slivers: [
          // Not a lazy list, which would only guess where the first day is.
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, entry) in past.indexed)
                  _Entry(
                    entry: entry,
                    today: view.today,
                    peak: view.timeline.peak,
                    startsLine: index == 0,
                  ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            key: today,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (view.passports.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      context.spacing.md,
                      context.spacing.xs,
                      context.spacing.md,
                      context.spacing.xs,
                    ),
                    child: TimelineScrubber(view: view),
                  ),
                _Today(
                  date: view.today,
                  earlier: past.length,
                  onShowEarlier: showPast,
                  endsLine: upcoming.isEmpty,
                ),
              ],
            ),
          ),
          if (upcoming.isEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                context.spacing.lg,
                context.spacing.sm,
                context.spacing.lg,
                0,
              ),
              sliver: SliverToBoxAdapter(
                child: Text(
                  view.endedPassport.match(
                    () => context.l10n.timelineEmpty,
                    (_) => context.l10n.timelineNoPassport,
                  ),
                ),
              ),
            )
          else
            SliverList.builder(
              itemCount: upcoming.length,
              itemBuilder: (context, index) => _Entry(
                entry: upcoming[index],
                today: view.today,
                peak: view.timeline.peak,
                endsLine: index == upcoming.length - 1,
              ),
            ),
          SliverSafeArea(
            top: false,
            sliver: SliverToBoxAdapter(
              child: SizedBox(height: context.mapTokens.tabBarHeight),
            ),
          ),
        ],
      ),
    );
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
