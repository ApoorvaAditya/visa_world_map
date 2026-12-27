import 'package:material_ui/material_ui.dart';

/// The outline of a boarding pass: a rounded card with a notch on each side,
/// where the stub tears off.
class TicketBorder extends ShapeBorder {
  /// Creates the outline, with the notches [stubHeight] above the bottom.
  const new({required this.stubHeight, this.radius = 20, this.notch = 8});

  /// Height of the part below the notches.
  final double stubHeight;

  /// Radius of the corners.
  final double radius;

  /// Radius of the notches.
  final double notch;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final y = rect.bottom - stubHeight;
    Rect hole(double x) => Rect.fromCircle(center: Offset(x, y), radius: notch);
    return Path.combine(
      PathOperation.difference,
      Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius))),
      Path()
        ..addOval(hole(rect.left))
        ..addOval(hole(rect.right)),
    );
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => TicketBorder(
    stubHeight: stubHeight * t,
    radius: radius * t,
    notch: notch * t,
  );
}
