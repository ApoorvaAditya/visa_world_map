import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/map_colors.dart';

// The design tokens (`context.spacing`, `context.radii`, `context.sizes`,
// ...) come with this file, so a widget needs one import for its whole look.
export 'package:app_theme/app_theme.dart';

/// Short-hands for reading the theme from a [BuildContext].
extension ThemeContext on BuildContext {
  /// The active [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// The active [ColorScheme].
  ColorScheme get colorScheme => theme.colorScheme;

  /// The active [TextTheme].
  TextTheme get textTheme => theme.textTheme;

  /// Whether text is so large that things next to each other need to go below
  /// each other.
  bool get hasLargeText => MediaQuery.textScalerOf(this).scale(1) > 1.4;

  /// The active [MapColors]; falls back to [MapColors.greenToRed] so a missing
  /// extension can never crash a widget.
  MapColors get mapColors =>
      theme.extension<MapColors>() ?? MapColors.greenToRed;
}
