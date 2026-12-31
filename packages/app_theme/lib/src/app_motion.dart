import 'package:material_ui/material_ui.dart';

/// How long movements take.
///
/// Read it with `context.motion`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppMotion extends ThemeExtension<AppMotion> {
  /// Creates the motion tokens.
  const new({
    required this.sheet,
    required this.shimmer,
    required this.flip,
    required this.flipStagger,
  });

  /// The template's default motion.
  static const AppMotion regular = AppMotion(
    sheet: Duration(milliseconds: 420),
    shimmer: Duration(milliseconds: 1500),
    flip: Duration(milliseconds: 95),
    flipStagger: Duration(milliseconds: 80),
  );

  /// A sheet coming or going.
  final Duration sheet;

  /// One sweep of light across a loading placeholder.
  final Duration shimmer;

  /// One flap of a split-flap number falling. A tile that changes turns a few
  /// of them, and takes twice as long for the last one.
  final Duration flip;

  /// How much later each tile of a split-flap number turns than the one
  /// before it.
  final Duration flipStagger;

  @override
  AppMotion copyWith({
    Duration? sheet,
    Duration? shimmer,
    Duration? flip,
    Duration? flipStagger,
  }) => AppMotion(
    sheet: sheet ?? this.sheet,
    shimmer: shimmer ?? this.shimmer,
    flip: flip ?? this.flip,
    flipStagger: flipStagger ?? this.flipStagger,
  );

  @override
  AppMotion lerp(covariant AppMotion? other, double progress) {
    if (other == null) return this;
    // A duration does not blend: the nearer theme wins.
    if (progress >= 0.5) return other;
    return this;
  }
}
