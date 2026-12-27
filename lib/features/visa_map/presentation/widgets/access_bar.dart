import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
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
  const new({required this.state, super.key});

  /// What the globe shows.
  final VisaMapReady state;

  @override
  Widget build(BuildContext context) {
    final parts = [
      for (final status in [AccessStatus.covered, ...AccessStatus.groups])
        if (state.countOf(status) case final count
            when count > 0 || state.filter.contains(status))
          (status, count),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.spacing.sm,
      children: [
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              height: 12,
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
            return Wrap(
              children: [
                for (final (status, count) in parts)
                  SizedBox(
                    width: constraints.maxWidth / perRow,
                    child: _Part(
                      status: status,
                      count: count,
                      isSelected: state.filter.contains(status),
                      isShown: _isShown(status),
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
      state.filter.isEmpty || state.filter.contains(status);
}

class _Part extends StatelessWidget {
  const new({
    required this.status,
    required this.count,
    required this.isSelected,
    required this.isShown,
  });

  final AccessStatus status;
  final int count;
  final bool isSelected;
  final bool isShown;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void toggle() =>
        context.read<VisaMapBloc>().add(VisaMapEvent.filterToggled(status));
    return Semantics(
      label: l10n.filterWithCount(status.label(l10n), count),
      button: true,
      selected: isSelected,
      onTap: toggle,
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: toggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
            child: Row(
              spacing: 8,
              children: [
                StatusDot(status),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.number(count),
                        style: context.textTheme.titleMedium?.copyWith(
                          height: 1.15,
                          fontFeatures: const [FontFeature.tabularFigures()],
                          color: isShown
                              ? null
                              : context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        status.label(l10n),
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isSelected
                              ? context.colorScheme.onSurface
                              : context.colorScheme.onSurfaceVariant,
                          fontWeight: isSelected ? FontWeight.w700 : null,
                        ),
                      ),
                    ],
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
