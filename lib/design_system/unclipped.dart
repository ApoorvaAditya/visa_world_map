import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Paints [child], a native control of `cupertino_native_better`, without two
/// things the package puts around it:
///
/// - The rectangle it is cut to. Apple's glass grows under a finger, and would
///   lose its edges.
/// - Empty native views, several times as large as the screen, that it lays
///   under a control on a drawer. iOS cuts each of them to the round corners of
///   the drawer again for every frame in which the drawer moves, which made
///   drawers lag. They are for apps where a drawer lies on Flutter's own
///   drawing next to native views. Here it always lies on the globe, a native
///   view that fills the window, and that does the same.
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

  /// A native view this many times as wide as the control is not the control.
  // not-a-token: a ratio, not a size
  static const double _muchWider = 4;

  @override
  void addLayer(Layer layer) {
    if (layer case PlatformViewLayer(:final rect)
        when rect.width > estimatedBounds.width * _muchWider) {
      // Nothing else would let go of it.
      LayerHandle<Layer>(layer).layer = null;
      return;
    }
    super.addLayer(layer);
  }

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
