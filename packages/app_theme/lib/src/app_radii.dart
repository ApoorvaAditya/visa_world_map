import 'package:material_ui/material_ui.dart';

/// Corner radii.
///
/// Read it with `context.radii`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppRadii extends ThemeExtension<AppRadii> {
  /// Creates the radii tokens.
  const new({
    required this.xs,
    required this.sm,
    required this.card,
    required this.sheet,
  }) : assert(
         xs >= 0 && sm >= 0 && card >= 0 && sheet >= 0,
         'Radii must be non-negative.',
       );

  /// The template's default radii.
  static const AppRadii regular = AppRadii(xs: 4, sm: 8, card: 26, sheet: 28);

  /// Small shapes: a skeleton text line.
  final double xs;

  /// Boxes and images.
  final double sm;

  /// A grouped section (a card of rows).
  final double card;

  /// A sheet or a side panel.
  final double sheet;

  @override
  AppRadii copyWith({double? xs, double? sm, double? card, double? sheet}) =>
      AppRadii(
        xs: xs ?? this.xs,
        sm: sm ?? this.sm,
        card: card ?? this.card,
        sheet: sheet ?? this.sheet,
      );

  @override
  AppRadii lerp(covariant AppRadii? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end.
    final t = progress.clamp(0.0, 1.0);
    return AppRadii(
      xs: xs + (other.xs - xs) * t,
      sm: sm + (other.sm - sm) * t,
      card: card + (other.card - card) * t,
      sheet: sheet + (other.sheet - sheet) * t,
    );
  }
}
