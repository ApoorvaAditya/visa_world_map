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

  testWidgets('leaves out the native views that cover the screen', (
    tester,
  ) async {
    final key = GlobalKey();
    await tester.pumpWidget(
      Center(
        child: RepaintBoundary(
          key: key,
          child: const Unclipped(child: _NativeViews()),
        ),
      ),
    );
    List<int> views(Layer? layer) => switch (layer) {
      null => [],
      PlatformViewLayer(:final viewId) => [viewId, ...views(layer.nextSibling)],
      ContainerLayer(:final firstChild) => [
        ...views(firstChild),
        ...views(layer.nextSibling),
      ],
      _ => views(layer.nextSibling),
    };
    expect(views(tester.renderObject(find.byKey(key)).debugLayer), [2]);
  });
}

/// A control, view 2, with a view that covers the screen under it, as
/// `cupertino_native_better` paints them.
class _NativeViews extends LeafRenderObjectWidget {
  const new();

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderViews();
}

class _RenderViews extends RenderBox {
  @override
  bool get alwaysNeedsCompositing => true;

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      constraints.constrain(const Size.square(44));

  @override
  void performLayout() => size = computeDryLayout(constraints);

  @override
  void paint(PaintingContext context, Offset offset) {
    final rect = offset & size;
    context
      ..addLayer(PlatformViewLayer(rect: rect.inflate(2000), viewId: 1))
      ..addLayer(PlatformViewLayer(rect: rect, viewId: 2));
  }
}

int _siblings(Layer first, int Function(Layer?) count) {
  var sum = 0;
  for (var next = first.nextSibling; next != null; next = next.nextSibling) {
    sum += count(next);
  }
  return sum;
}
