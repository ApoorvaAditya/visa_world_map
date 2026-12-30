import 'package:material_ui/material_ui.dart';

/// How long movements take.
///
/// Read it with `context.motion`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppMotion extends ThemeExtension<AppMotion> {
  /// Creates the motion tokens.
  const new({required this.sheet, required this.shimmer});

  /// The template's default motion.
  static const AppMotion regular = AppMotion(
    sheet: Duration(milliseconds: 420),
    shimmer: Duration(milliseconds: 1500),
  );

  /// A sheet coming or going.
  final Duration sheet;

  /// One sweep of light across a loading placeholder.
  final Duration shimmer;

  @override
  AppMotion copyWith({Duration? sheet, Duration? shimmer}) =>
      AppMotion(sheet: sheet ?? this.sheet, shimmer: shimmer ?? this.shimmer);

  @override
  AppMotion lerp(covariant AppMotion? other, double progress) {
    if (other == null) return this;
    // A duration does not blend: the nearer theme wins.
    if (progress >= 0.5) return other;
    return this;
  }
}
