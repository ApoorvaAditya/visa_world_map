import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The world in one bar, divided by how you get in, easiest first. The parts
/// below it are the legend of the globe and filter it.
class AccessBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.view, super.key});

  /// What the globe shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final parts = [
      for (final status in [AccessStatus.covered, ...AccessStatus.groups])
        if (view.countOf(status) case final count
            when count > 0 || view.filter.contains(status))
          (status, count),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: SizedBox(
              height: 8,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 2,
                children: [
                  for (final (status, count) in parts)
                    Expanded(
                      // Even one place stays visible.
                      flex: count + 3,
                      child: AnimatedOpacity(
                        opacity: _isShown(status) ? 1 : 0.25,
                        duration: const Duration(milliseconds: 200),
                        child: ColoredBox(
                          color:
                              status.colorIn(context.mapColors) ??
                              context.colorScheme.onSurface.withValues(
                                alpha: 0.18,
                              ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final perRow = context.hasLargeText ? 1 : 3;
            final gap = context.spacing.sm;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final (status, count) in parts)
                  SizedBox(
                    width: (constraints.maxWidth - gap * (perRow - 1)) / perRow,
                    child: _Part(
                      status: status,
                      count: count,
                      isSelected: view.filter.contains(status),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  bool _isShown(AccessStatus status) =>
      view.filter.isEmpty || view.filter.contains(status);
}

/// A button that shows only its part on the globe and in the list. Several can
/// be on.
class _Part extends StatelessWidget {
  const new({
    required this.status,
    required this.count,
    required this.isSelected,
  });

  final AccessStatus status;
  final int count;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    void toggle() =>
        context.read<VisaMapBloc>().add(VisaMapEvent.filterToggled(status));
    return Semantics(
      label: l10n.filterWithCount(status.label(l10n), count),
      button: true,
      selected: isSelected,
      onTap: toggle,
      excludeSemantics: true,
      child: Material(
        color: isSelected ? scheme.onSurface : scheme.surfaceContainerHigh,
        shape: const RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: toggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: 6,
                  children: [
                    StatusDot(status),
                    Expanded(
                      child: Text(
                        l10n.number(count),
                        style: context.textTheme.titleMedium?.copyWith(
                          color: isSelected ? scheme.surface : null,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  status.label(l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: isSelected
                        ? scheme.surface
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
