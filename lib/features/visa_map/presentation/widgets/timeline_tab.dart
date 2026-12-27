import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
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
  const new({required this.state, super.key});

  /// What the map shows.
  final VisaMapReady state;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: EdgeInsets.all(context.spacing.md),
    sliver: SliverList.list(
      children: [
        if (state.timeline.isEmpty)
          Padding(
            padding: EdgeInsets.all(context.spacing.md),
            child: Text(
              context.l10n.timelineEmpty,
              textAlign: TextAlign.center,
            ),
          ),
        for (final (index, entry) in state.timeline.indexed)
          _Entry(
            // The date is unique, and keeps an open list open.
            key: ValueKey(entry.date),
            entry: entry,
            today: state.today,
            catalog: state.catalog,
            isLast: index == state.timeline.length - 1,
            isShown: state.preview == Some(entry.date),
          ),
      ],
    ),
  );
}

class _Entry extends HookWidget {
  const new({
    required this.entry,
    required this.today,
    required this.catalog,
    required this.isLast,
    required this.isShown,
    super.key,
  });

  static const int _short = 4;

  final TimelineEntry entry;
  final CalendarDate today;
  final VisaCatalog catalog;
  final bool isLast;
  final bool isShown;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final scheme = context.colorScheme;
    final showAll = useState(false);
    final changes = {for (final change in entry.changes) change.place: change};
    final sorted = names.sorted(changes.keys);
    final harder = entry.changes
        .where((c) => c.before.status.isEasierThan(c.after.status))
        .length;
    final easier = entry.changes
        .where((c) => c.after.status.isEasierThan(c.before.status))
        .length;
    final other = entry.changes.length - harder - easier;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.md,
        children: [
          _Rail(isLast: isLast),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: context.spacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: context.spacing.xs,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: context.spacing.sm,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          entry.date.label(l10n),
                          style: context.textTheme.headlineSmall,
                        ),
                      ),
                      Text(
                        l10n.timelineIn(today.daysUntil(entry.date)),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  for (final cause in entry.causes)
                    Text(
                      cause.label(l10n, names),
                      style: context.textTheme.bodyMedium,
                    ),
                  for (final line in [
                    if (harder > 0) l10n.timelineHarder(harder),
                    if (easier > 0) l10n.timelineEasier(easier),
                    if (other > 0) l10n.timelineSameStatus(other),
                    if (entry.changes.isEmpty) l10n.timelineNoChange,
                  ])
                    Text(line, style: context.textTheme.titleSmall),
                  for (final code
                      in showAll.value ? sorted : sorted.take(_short))
                    if ((catalog.places[code], changes[code]) case (
                      final Place place,
                      final PlaceChange change,
                    ))
                      _ChangeRow(place: place, change: change),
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
                  if (entry.changes.isNotEmpty)
                    FilledButton.tonal(
                      onPressed: () => _preview(context),
                      child: Text(
                        isShown ? l10n.backToToday : l10n.showMapAfter,
                      ),
                    ),
                ],
              ),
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

class _Rail extends StatelessWidget {
  const new({required this.isLast});

  final bool isLast;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const SizedBox(height: 6),
      DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: context.colorScheme.primary, width: 3),
        ),
        child: const SizedBox.square(dimension: 14),
      ),
      if (!isLast)
        Expanded(
          child: ColoredBox(
            color: context.colorScheme.outlineVariant,
            child: const SizedBox(width: 2),
          ),
        ),
    ],
  );
}

class _ChangeRow extends StatelessWidget {
  const new({required this.place, required this.change});

  final Place place;
  final PlaceChange change;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final PlaceChange(:before, :after) = change;
    // Same status: the stay is what changes.
    final sameStatus = before.status == after.status;
    String words(String? stay, String status) =>
        sameStatus ? stay ?? status : status;
    return MergeSemantics(
      child: InkWell(
        onTap: () => CountryRoute(code: place.code.value).go(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            spacing: context.spacing.sm,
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
                    StatusLabel(
                      after.status,
                      before: sameStatus ? null : before.status,
                      text: l10n.timelineChange(
                        words(
                          before.stayLabel(l10n),
                          before.status.label(l10n),
                        ),
                        words(after.stayLabel(l10n), after.status.label(l10n)),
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
}
