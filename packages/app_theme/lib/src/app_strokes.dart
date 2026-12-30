import 'package:material_ui/material_ui.dart';

/// Line widths.
///
/// Read it with `context.strokes`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppStrokes extends ThemeExtension<AppStrokes> {
  /// Creates the strokes tokens.
  const new({required this.hairline, required this.divider})
    : assert(hairline > 0 && divider > 0, 'Strokes must be visible.');

  /// The template's default strokes.
  static const AppStrokes regular = AppStrokes(hairline: 0.5, divider: 1);

  /// Between the rows of a grouped section.
  final double hairline;

  /// Between two regions of a screen.
  final double divider;

  @override
  AppStrokes copyWith({double? hairline, double? divider}) => AppStrokes(
    hairline: hairline ?? this.hairline,
    divider: divider ?? this.divider,
  );

  @override
  AppStrokes lerp(covariant AppStrokes? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end.
    final t = progress.clamp(0.0, 1.0);
    return AppStrokes(
      hairline: hairline + (other.hairline - hairline) * t,
      divider: divider + (other.divider - divider) * t,
    );
  }
}
