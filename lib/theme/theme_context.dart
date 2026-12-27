import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/app_spacing.dart';
import 'package:visa_world_map/theme/map_colors.dart';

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

  /// The active [AppSpacing]; falls back to [AppSpacing.regular] so a missing
  /// extension can never crash a widget.
  AppSpacing get spacing => theme.extension<AppSpacing>() ?? AppSpacing.regular;

  /// The active [MapColors]; falls back to [MapColors.greenToRed] so a missing
  /// extension can never crash a widget.
  MapColors get mapColors =>
      theme.extension<MapColors>() ?? MapColors.greenToRed;
}
