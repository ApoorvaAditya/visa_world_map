import 'package:material_ui/material_ui.dart';

/// Gaps and padding, on a 4-point grid (with a 2-point step for tight text
/// stacks and a 12-point step for list rows).
///
/// Read it with `context.spacing`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppSpacing extends ThemeExtension<AppSpacing> {
  /// Creates the spacing tokens.
  const new({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.smPlus,
    required this.md,
    required this.lg,
    required this.xl,
  }) : assert(
         xxs >= 0 &&
             xs >= xxs &&
             sm >= xs &&
             smPlus >= sm &&
             md >= smPlus &&
             lg >= md &&
             xl >= lg,
         'Spacing must be non-negative and grow from xxs to xl.',
       );

  /// The template's default spacing.
  static const AppSpacing regular = AppSpacing(
    xxs: 2,
    xs: 4,
    sm: 8,
    smPlus: 12,
    md: 16,
    lg: 24,
    xl: 32,
  );

  /// Between lines of text that belong together.
  final double xxs;

  /// Extra small gap.
  final double xs;

  /// Small gap.
  final double sm;

  /// Between small and medium: the vertical padding of a list row.
  final double smPlus;

  /// Medium gap: the usual padding of a screen or a row.
  final double md;

  /// Large gap.
  final double lg;

  /// Extra large gap.
  final double xl;

  @override
  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? smPlus,
    double? md,
    double? lg,
    double? xl,
  }) => AppSpacing(
    xxs: xxs ?? this.xxs,
    xs: xs ?? this.xs,
    sm: sm ?? this.sm,
    smPlus: smPlus ?? this.smPlus,
    md: md ?? this.md,
    lg: lg ?? this.lg,
    xl: xl ?? this.xl,
  );

  @override
  AppSpacing lerp(covariant AppSpacing? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end.
    final t = progress.clamp(0.0, 1.0);
    return AppSpacing(
      xxs: xxs + (other.xxs - xxs) * t,
      xs: xs + (other.xs - xs) * t,
      sm: sm + (other.sm - sm) * t,
      smPlus: smPlus + (other.smPlus - smPlus) * t,
      md: md + (other.md - md) * t,
      lg: lg + (other.lg - lg) * t,
      xl: xl + (other.xl - xl) * t,
    );
  }
}
