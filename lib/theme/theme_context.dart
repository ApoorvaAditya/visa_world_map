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

  /// The active [AppSpacing]; falls back to [AppSpacing.regular] so a missing
  /// extension can never crash a widget.
  AppSpacing get spacing => theme.extension<AppSpacing>() ?? AppSpacing.regular;

  /// The active [MapColors]; falls back to [MapColors.dark] so a missing
  /// extension can never crash a widget.
  MapColors get mapColors => theme.extension<MapColors>() ?? MapColors.dark;
}
