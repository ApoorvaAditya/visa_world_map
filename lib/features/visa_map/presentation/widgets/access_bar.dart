import 'package:fast_immutable_collections/fast_immutable_collections.dart';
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
  final IMap<PlaceCode, PlaceAccess>? access;

  @override
  Widget build(BuildContext context) {
    final parts = [
      for (final status in AccessStatus.shown)
        if (_countOf(status) case final count
            when count > 0 || view.filter.contains(status))
          (status, count),
    ];
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          context.mapTokens.accessBarHeight / 2,
        ),
        child: SizedBox(
          height: context.mapTokens.accessBarHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.spacing.xxs,
            children: [
              for (final (status, count) in parts)
                Expanded(
                  // Even one place stays visible.
                  flex: count + 3,
                  child: AnimatedOpacity(
                    opacity: _isShown(status)
                        ? 1
                        : context.mapTokens.filteredOutOpacity,
                    duration: context.mapTokens.fade,
                    child: ColoredBox(
                      color:
                          status.colorIn(context.mapColors) ??
                          context.colorScheme.onSurface.withValues(
                            alpha: context.mapTokens.emptyPartOpacity,
                          ),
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
