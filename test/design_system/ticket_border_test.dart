import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ticket_border.dart';

void main() {
  const rect = Rect.fromLTWH(0, 0, 200, 100);
  const border = TicketBorder(stubHeight: 40);

  test('has a notch on each side, above the stub', () {
    final path = border.getInnerPath(rect);
    expect(path.contains(const Offset(3, 60)), isFalse);
    expect(path.contains(const Offset(197, 60)), isFalse);
    expect(path.contains(const Offset(3, 40)), isTrue);
    expect(path.contains(const Offset(100, 60)), isTrue);
    expect(path.contains(const Offset(1, 1)), isFalse);
    expect(border.dimensions, EdgeInsets.zero);
  });

  test('scales as a whole', () {
    final half = border.scale(0.5);
    expect(half, isA<TicketBorder>());
    final path = half.getOuterPath(rect);
    expect(path.contains(const Offset(1, 80)), isFalse);
    expect(path.contains(const Offset(1, 60)), isTrue);
  });
}
