import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/unclipped.dart';

void main() {
  /// How many clips [child] leaves on the screen. A composited child makes
  /// each of them a layer, as a native view does.
  Future<int> clipsOf(WidgetTester tester, Widget child) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(key: key, child: child),
      ),
    );
    final layer = tester.renderObject(find.byKey(key)).debugLayer;
    int count(Layer? layer) => switch (layer) {
      null => 0,
      ContainerLayer(:final firstChild) =>
        (layer is ClipRectLayer ? 1 : 0) +
            count(firstChild) +
            (firstChild == null ? 0 : _siblings(firstChild, count)),
      _ => 0,
    };
    return count(layer);
  }

  const button = ClipRect(
    child: SizedBox.square(
      dimension: 44,
      child: RepaintBoundary(child: ColoredBox(color: Color(0xFFFFFFFF))),
    ),
  );

  testWidgets('what grows is not cut off', (tester) async {
    expect(await clipsOf(tester, button), 1);
    expect(await clipsOf(tester, const Unclipped(child: button)), 0);
    expect(tester.getSize(find.byType(Unclipped)), const Size.square(44));
  });
}

int _siblings(Layer first, int Function(Layer?) count) {
  var sum = 0;
  for (var next = first.nextSibling; next != null; next = next.nextSibling) {
    sum += count(next);
  }
  return sum;
}
