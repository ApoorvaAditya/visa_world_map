import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Paints [child] without the rectangles it is cut to.
///
/// Apple's glass grows under a finger. `cupertino_native_better` cuts its
/// buttons to their size at rest, so the glass would lose its edges.
class Unclipped extends SingleChildRenderObjectWidget {
  /// Paints [child] in full.
  const new({required Widget super.child, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderUnclipped();
}

class _RenderUnclipped extends RenderProxyBox {
  @override
  bool get alwaysNeedsCompositing => true;

  @override
  void paint(PaintingContext context, Offset offset) {
    final layer = ContainerLayer();
    context.pushLayer(layer, (_, offset) {
      _UnclippedContext(
        layer,
        offset & size,
      ).record((context) => super.paint(context, offset));
    }, offset);
  }
}

class _UnclippedContext extends PaintingContext {
  // The parameter of the superclass is private.
  // ignore: matching_super_parameters
  new(super.containerLayer, super.estimatedBounds);

  void record(void Function(PaintingContext context) paint) {
    paint(this);
    stopRecordingIfNeeded();
  }

  @override
  ClipRectLayer? pushClipRect(
    bool needsCompositing,
    Offset offset,
    Rect clipRect,
    PaintingContextCallback painter, {
    Clip clipBehavior = Clip.hardEdge,
    ClipRectLayer? oldLayer,
  }) {
    painter(this, offset);
    return null;
  }
}
