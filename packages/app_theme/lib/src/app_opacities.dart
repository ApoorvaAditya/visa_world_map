import 'package:material_ui/material_ui.dart';

/// How much of a colour shows through, from 0 (nothing) to 1 (all).
///
/// Read it with `context.opacities`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppOpacities extends ThemeExtension<AppOpacities> {
  /// Creates the opacities tokens.
  const new({
    required this.scrim,
    required this.hover,
    required this.placeholder,
    required this.placeholderShine,
  });

  /// The template's default opacities.
  static const AppOpacities regular = AppOpacities(
    scrim: 0.5,
    hover: 0.1,
    placeholder: 0.1,
    placeholderShine: 0.04,
  );

  /// The shade behind a sheet or a dialog.
  final double scrim;

  /// The tint of a menu item under a pointer or a finger.
  final double hover;

  /// The resting colour of a loading placeholder.
  final double placeholder;

  /// The sweep of light across a loading placeholder.
  final double placeholderShine;

  @override
  AppOpacities copyWith({
    double? scrim,
    double? hover,
    double? placeholder,
    double? placeholderShine,
  }) => AppOpacities(
    scrim: scrim ?? this.scrim,
    hover: hover ?? this.hover,
    placeholder: placeholder ?? this.placeholder,
    placeholderShine: placeholderShine ?? this.placeholderShine,
  );

  @override
  AppOpacities lerp(covariant AppOpacities? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end.
    final t = progress.clamp(0.0, 1.0);
    return AppOpacities(
      scrim: scrim + (other.scrim - scrim) * t,
      hover: hover + (other.hover - hover) * t,
      placeholder: placeholder + (other.placeholder - placeholder) * t,
      placeholderShine:
          placeholderShine + (other.placeholderShine - placeholderShine) * t,
    );
  }
}
