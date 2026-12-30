import 'package:material_ui/material_ui.dart';

/// Widths that decide the layout of a screen.
///
/// Read it with `context.layout`. The app registers it in its `ThemeData`;
/// without that, [regular] is used, so a widget can always read it.
@immutable
final class AppLayout extends ThemeExtension<AppLayout> {
  /// Creates the layout tokens.
  const new({
    required this.readableWidth,
    required this.minPaneWidth,
    required this.sheetAsideWidth,
  });

  /// The template's default layout.
  static const AppLayout regular = AppLayout(
    readableWidth: 720,
    minPaneWidth: 280,
    sheetAsideWidth: 432,
  );

  /// The widest a column of text or a form gets.
  final double readableWidth;

  /// The narrowest a pane may be beside a hinge.
  final double minPaneWidth;

  /// A sheet shown at the side of a wide window, with the space around it.
  final double sheetAsideWidth;

  @override
  AppLayout copyWith({
    double? readableWidth,
    double? minPaneWidth,
    double? sheetAsideWidth,
  }) => AppLayout(
    readableWidth: readableWidth ?? this.readableWidth,
    minPaneWidth: minPaneWidth ?? this.minPaneWidth,
    sheetAsideWidth: sheetAsideWidth ?? this.sheetAsideWidth,
  );

  @override
  AppLayout lerp(covariant AppLayout? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end.
    final t = progress.clamp(0.0, 1.0);
    return AppLayout(
      readableWidth: readableWidth + (other.readableWidth - readableWidth) * t,
      minPaneWidth: minPaneWidth + (other.minPaneWidth - minPaneWidth) * t,
      sheetAsideWidth:
          sheetAsideWidth + (other.sheetAsideWidth - sheetAsideWidth) * t,
    );
  }
}
