import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What will change, and when. A sliver.
class TimelineTab extends StatelessWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.lg),
    sliver: SliverList.list(
      children: [
        if (view.timeline.isEmpty)
          Padding(
            padding: EdgeInsets.all(context.spacing.md),
            child: Text(
              context.l10n.timelineEmpty,
              textAlign: TextAlign.center,
            ),
          ),
        for (final (index, entry) in view.timeline.indexed) ...[
          if (index > 0) const Divider(height: 0.5, thickness: 0.5),
          _Entry(
            // The date is unique, and keeps an open list open.
            key: ValueKey(entry.date),
            entry: entry,
            today: view.today,
            catalog: view.catalog,
            isShown: view.preview == Some(entry.date),
          ),
        ],
      ],
    ),
  );
}

class _Entry extends HookWidget {
  const new({
    required this.entry,
    required this.today,
    required this.catalog,
    required this.isShown,
    super.key,
  });

  static const int _short = 3;

  final TimelineEntry entry;
  final CalendarDate today;
  final VisaCatalog catalog;
  final bool isShown;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final showAll = useState(false);
    final changes = {
      for (final change in entry.placeChanges) change.place: change,
    };
    final sorted = names.sorted(changes.keys);
    final harder = entry.placeChanges
        .where((c) => c.before.status.isEasierThan(c.after.status))
        .length;
    final easier = entry.placeChanges
        .where((c) => c.after.status.isEasierThan(c.before.status))
        .length;
    final shorter = entry.placeChanges.where((c) => c.hasShorterStay).length;
    final other = entry.placeChanges.length - harder - easier - shorter;
    final large = context.hasLargeText;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.md),
      child: Flex(
        direction: large ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: large
            ? CrossAxisAlignment.stretch
            : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.md,
        children: [
          _Countdown(today.daysUntil(entry.date)),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.spacing.xs,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    entry.date.label(l10n),
                    style: context.textTheme.headlineSmall,
                  ),
                ),
                for (final cause in entry.reasons)
                  Text(
                    cause.label(l10n, names),
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                for (final line in [
                  if (harder > 0) l10n.timelineHarder(harder),
                  if (easier > 0) l10n.timelineEasier(easier),
                  if (shorter > 0) l10n.timelineShorter(shorter),
                  if (other > 0) l10n.timelineSameStatus(other),
                  if (entry.placeChanges.isEmpty) l10n.timelineNoChange,
                ])
                  Text(line, style: context.textTheme.titleSmall),
                if (entry.placeChanges.isNotEmpty)
                  _MapButton(
                    date: entry.date,
                    isShown: isShown,
                    onPressed: () => _preview(context),
                  ),
                for (final code in showAll.value ? sorted : sorted.take(_short))
                  if ((catalog.places[code], changes[code]) case (
                    final Place place,
                    final PlaceChange change,
                  ))
                    _ChangeRow(
                      place: place,
                      change: change,
                      // With one reason, it already says so above.
                      reason: entry.reasons.length > 1
                          ? entry.reasonFor(change)
                          : const None(),
                    ),
                if (sorted.length > _short)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: () => showAll.value = !showAll.value,
                      child: Text(
                        showAll.value
                            ? l10n.showLess
                            : l10n.showAll(sorted.length),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _preview(BuildContext context) {
    context.read<VisaMapBloc>().add(
      VisaMapEvent.previewed(isShown ? const None() : Some(entry.date)),
    );
    // Let the user see what they asked for.
    const SheetHeightRequest(SheetHeight.half).dispatch(context);
  }
}

/// The days that are left, large enough to read down the list.
class _Countdown extends StatelessWidget {
  const new(this.days);

  final int days;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      label: l10n.timelineIn(days),
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 56),
        child: Column(
          crossAxisAlignment: context.hasLargeText
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            Text(
              l10n.number(days),
              style: context.textTheme.headlineMedium?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              l10n.timelineDays(days),
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the globe as it will be on [date], and goes back to today. White
/// while it is on.
class _MapButton extends StatelessWidget {
  const new({
    required this.date,
    required this.isShown,
    required this.onPressed,
  });

  final CalendarDate date;
  final bool isShown;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: EdgeInsets.only(top: context.spacing.sm),
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 44),
            padding: const EdgeInsetsDirectional.only(start: 12, end: 16),
            backgroundColor: isShown
                ? scheme.onSurface
                : scheme.surfaceContainerHigh,
            foregroundColor: isShown ? scheme.surface : scheme.onSurface,
            textStyle: context.textTheme.labelLarge,
          ),
          onPressed: onPressed,
          icon: Icon(
            (isShown ? AppIcons.close : AppIcons.globe).of(context),
            size: 20,
          ),
          label: Text(
            isShown ? l10n.backToToday : l10n.showMapAfter(date.label(l10n)),
          ),
        ),
      ),
    );
  }
}

class _ChangeRow extends StatelessWidget {
  const new({required this.place, required this.change, required this.reason});

  final Place place;
  final PlaceChange change;
  final Option<TimelineCause> reason;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      onTap: () => CountryRoute(code: place.code.value).go(context),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Row(
          spacing: context.spacing.md,
          children: [
            PlaceFlag(place, size: 22),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.placeNames.nameOf(place.code),
                    style: context.textTheme.titleMedium,
                  ),
                  StatusChange(before: change.before, after: change.after),
                  if (reason case Some(value: final reason))
                    Text(
                      reason.label(context.l10n, context.placeNames),
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
