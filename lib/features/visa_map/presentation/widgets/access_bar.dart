import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The world in one bar, divided by how you get in, easiest first. The
/// [StatusFilter] over the globe is its legend.
class AccessBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.view, this.access, super.key});

  /// What the globe shows.
  final MapView view;

  /// The places to count in place of those of today, such as those of another
  /// day.
  final Map<PlaceCode, PlaceAccess>? access;

  @override
  Widget build(BuildContext context) {
    final parts = [
      for (final status in [AccessStatus.covered, ...AccessStatus.groups])
        if (_countOf(status) case final count
            when count > 0 || view.filter.contains(status))
          (status, count),
    ];
    return ExcludeSemantics(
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
                          context.colorScheme.onSurface.withValues(alpha: 0.18),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  int _countOf(AccessStatus status) => switch (access) {
    null => view.countOf(status),
    final access =>
      access.values.where((answer) => answer.status.group == status).length,
  };

  bool _isShown(AccessStatus status) =>
      view.filter.isEmpty || view.filter.contains(status);
}
