import 'package:app_theme/src/app_layout.dart';
import 'package:app_theme/src/app_motion.dart';
import 'package:app_theme/src/app_opacities.dart';
import 'package:app_theme/src/app_radii.dart';
import 'package:app_theme/src/app_sizes.dart';
import 'package:app_theme/src/app_spacing.dart';
import 'package:app_theme/src/app_strokes.dart';
import 'package:material_ui/material_ui.dart';

/// Every token set at its default, for `ThemeData.extensions`.
const List<ThemeExtension<dynamic>> appDesignTokens = [
  AppSpacing.regular,
  AppRadii.regular,
  AppSizes.regular,
  AppStrokes.regular,
  AppOpacities.regular,
  AppMotion.regular,
  AppLayout.regular,
];

/// Reads the design tokens from the theme. A token set the theme lacks
/// falls back to its `regular` values, so a missing extension can never
/// crash a widget.
extension DesignTokens on BuildContext {
  /// The active [AppSpacing].
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.regular;

  /// The active [AppRadii].
  AppRadii get radii =>
      Theme.of(this).extension<AppRadii>() ?? AppRadii.regular;

  /// The active [AppSizes].
  AppSizes get sizes =>
      Theme.of(this).extension<AppSizes>() ?? AppSizes.regular;

  /// The active [AppStrokes].
  AppStrokes get strokes =>
      Theme.of(this).extension<AppStrokes>() ?? AppStrokes.regular;

  /// The active [AppOpacities].
  AppOpacities get opacities =>
      Theme.of(this).extension<AppOpacities>() ?? AppOpacities.regular;

  /// The active [AppMotion].
  AppMotion get motion =>
      Theme.of(this).extension<AppMotion>() ?? AppMotion.regular;

  /// The active [AppLayout].
  AppLayout get layout =>
      Theme.of(this).extension<AppLayout>() ?? AppLayout.regular;
}
