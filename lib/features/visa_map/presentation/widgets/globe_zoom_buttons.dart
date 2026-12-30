import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Zoom for people with a mouse, in the corner of wide windows. Phones have
/// two fingers and no room.
class GlobeZoomButtons extends StatelessWidget {
  /// Creates the buttons.
  const new({required this.onZoom, super.key});

  /// Called with how many times closer to get.
  final ValueChanged<double> onZoom;

  @override
  Widget build(BuildContext context) => SafeArea(
    minimum: EdgeInsets.all(context.spacing.md),
    child: Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.sm,
        children: [
          GlassIconButton(
            icon: AppIcons.add,
            label: context.l10n.mapZoomIn,
            onPressed: () => onZoom(2),
          ),
          GlassIconButton(
            icon: AppIcons.remove,
            label: context.l10n.mapZoomOut,
            onPressed: () => onZoom(0.5),
          ),
        ],
      ),
    ),
  );
}
