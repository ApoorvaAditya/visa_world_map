import 'dart:math';

import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonConfig, CNSymbol, CNTabBar, CNTabBarItem;
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/design_system/unclipped.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

// The only file that knows `liquid_glass_widgets` (ADR 0016). Glass is for
// controls that float; what people read lies on an opaque sheet or panel.
//
// On Apple platforms the glass is Apple's own, because only that follows what
// the user chose in the system settings: Reduce Transparency, and how clear or
// tinted Liquid Glass is. Flutter cannot read either.

/// Prepares glass for everything below it. Goes around the whole app.
class GlassScope extends StatelessWidget {
  /// Creates the scope.
  const new({required this.child, super.key});

  /// The app.
  final Widget child;

  @override
  Widget build(BuildContext context) => LiquidGlassWidgets.wrap(
    theme: const GlassThemeData.ios27(),
    // The app's theme, not the device's: the user can choose another one.
    brightnessResolver: Theme.maybeBrightnessOf,
    child: child,
  );
}

/// How far a [GlassSheet] is pulled up.
enum SheetHeight {
  /// Only its top edge shows.
  peek,

  /// It shares the screen with what is behind it.
  half,

  /// It fills the screen.
  full,
}

/// Asks the [AppDrawer] around the sender for another height. Without a
/// drawer around it, nothing happens.
class SheetHeightRequest extends Notification {
  /// Asks for [height].
  const new(this.height);

  /// The height to move to.
  final SheetHeight height;
}

/// Tells the [AppDrawer] around the sender how high its page is, so that it
/// comes up no higher than that. Sent by [FitsDrawer].
class _PageHeight extends Notification {
  const new(this.height);

  /// `null` for a page that takes all the height there is.
  final double? height;
}

/// Lets the drawer around [context] be as high as it can again, when a page in
/// [FitsDrawer] makes way for one that is not.
void fillDrawer(BuildContext context) =>
    const _PageHeight(null).dispatch(context);

/// A page that may be lower than its drawer: the drawer then ends where the
/// page does. Without this around its page, a drawer has the same heights
/// whatever lies on it.
///
/// [child] has to take no more height than it needs. What scrolls in it has to
/// be as high as what it holds, as with [ScrollView.shrinkWrap].
class FitsDrawer extends HookWidget {
  /// Wraps the page [child].
  const new({required this.child, this.atLeast = 0, super.key});

  /// The page.
  final Widget child;

  /// The drawer is no lower than this, however little the page holds.
  final double atLeast;

  @override
  Widget build(BuildContext context) {
    final height = useRef<double>(0);
    void tell(double height) =>
        _PageHeight(max(height, atLeast)).dispatch(context);
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (notification) {
        final metrics = notification.metrics;
        final hidden = metrics.maxScrollExtent - metrics.minScrollExtent;
        // Without room for the list, what stands above it is cut off, too.
        if (metrics.axis == Axis.vertical &&
            metrics.viewportDimension > 0 &&
            hidden > 0) {
          tell(height.value + hidden);
        }
        return false;
      },
      child: _Measured(
        onLayout: (value, room) {
          height.value = value;
          // One that takes all the room there is may need more.
          if (value > room - 0.5) return;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) tell(value);
          });
        },
        child: child,
      ),
    );
  }
}

/// Calls [onLayout] with the height of [child] and the one it had room for,
/// whenever they change.
class _Measured extends SingleChildRenderObjectWidget {
  const new({required this.onLayout, required super.child});

  final void Function(double height, double room) onLayout;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderMeasured(onLayout);

  @override
  void updateRenderObject(BuildContext context, _RenderMeasured renderObject) =>
      renderObject.onLayout = onLayout;
}

class _RenderMeasured extends RenderProxyBox {
  new(this.onLayout);

  void Function(double height, double room) onLayout;
  (double, double)? _told;

  @override
  void performLayout() {
    super.performLayout();
    final now = (size.height, constraints.maxHeight);
    if (now == _told) return;
    _told = now;
    onLayout(now.$1, now.$2);
  }
}

/// Keeps all drags on [child] from the drawer it lies on, for controls that
/// turn or slide by themselves.
class KeepsDrags extends HookWidget {
  /// Wraps the control [child].
  const new({required this.child, super.key});

  /// The control.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = useRef<PointerDownEvent?>(null);
    return Listener(
      onPointerDown: (event) => start.value = event,
      // The package forgets at once what it hears when a finger goes down.
      onPointerMove: (_) {
        if (start.value case final PointerDownEvent event) {
          InteractionNotification(event).dispatch(context);
        }
      },
      child: NotificationListener<Notification>(
        // The drawer would take the control for a list it has to work with.
        onNotification: (notification) =>
            notification is ScrollNotification ||
            notification is ScrollMetricsNotification,
        child: child,
      ),
    );
  }
}

/// Pulls the drawer around [context] down to half, so that the globe can be
/// seen. A page that opens over it right after starts there too.
void uncoverGlobe(BuildContext context) {
  const SheetHeightRequest(SheetHeight.half).dispatch(context);
  DrawerHeights.maybeOf(context)?.value = SheetHeight.half;
}

/// What a page of the app lies on: a sheet at the bottom of narrow windows, a
/// panel at the side of wide ones.
class AppDrawer extends StatelessWidget {
  /// Creates the drawer.
  const new({required this.kind, required this.child, super.key});

  /// What it is for.
  final DrawerKind kind;

  /// Content of the drawer.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isOnTop = ModalRoute.of(context)?.isCurrent ?? true;
    if (!drawersStandAside(context)) {
      return GlassSheet(kind: kind, isOnTop: isOnTop, child: child);
    }
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: SizedBox(
        width: context.layout.sheetAsideWidth,
        height: double.infinity,
        child: SafeArea(
          minimum: EdgeInsets.all(context.spacing.md),
          child: SolidPanel(
            child: _WhenOnTop(isOnTop: isOnTop, child: child),
          ),
        ),
      ),
    );
  }
}

/// A sheet that comes up from the bottom of the window. See [DrawerKind] for
/// how it moves.
class GlassSheet extends HookWidget {
  /// Creates the sheet.
  const new({
    required this.kind,
    required this.child,
    this.isOnTop = true,
    super.key,
  });

  /// Part of the height that [SheetHeight.half] covers.
  // not-a-token: a share of the screen's height, not a size
  static const double halfFraction = 0.5;

  // not-a-token: a share of the screen's height, not a size
  /// Part of the height that [SheetHeight.full] covers, at most.
  // not-a-token: a fraction of the screen, not a size
  static const double fullFraction = 0.86;

  /// Two heights closer to each other than this are one.
  // not-a-token: when two stops count as one, not something anyone sees
  static const double _sameHeight = 48;

  /// A sheet this close to where it rests has not been moved.
  // not-a-token: a tolerance, not something anyone sees
  static const double _still = 1;

  /// What it is for.
  final DrawerKind kind;

  /// Whether no other drawer covers it.
  final bool isOnTop;

  /// Content of the sheet.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final controller = useMemoized(GlassModalSheetController.new);
    final shared = DrawerHeights.maybeOf(context);
    final start = useMemoized(
      () => switch ((kind, shared?.value)) {
        (DrawerKind.page, _) || (_, SheetHeight.full) => SheetHeight.full,
        // As high as the one below it, but high enough to read.
        (_, SheetHeight.half || SheetHeight.peek || null) => SheetHeight.half,
      },
    );
    final height = useState(start);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final screen = MediaQuery.sizeOf(context).height;
    final page = useState<double?>(null);
    final full = min(screen * fullFraction, page.value ?? double.infinity);
    // A low page is all in sight at half the screen, so that its drawer never
    // looks pulled up, whatever it came from.
    final isLow =
        kind == DrawerKind.map && full <= screen * halfFraction + _sameHeight;
    final stops = switch (kind) {
      DrawerKind.page => const [SheetHeight.full],
      DrawerKind.map when !isLow => SheetHeight.values,
      DrawerKind.map when full > context.sizes.sheetPeek + _sameHeight =>
        const [SheetHeight.peek, SheetHeight.half],
      DrawerKind.map => const [SheetHeight.half],
    };
    // How high it is when its page is not low. The others go by this, so that
    // a low page in between does not lower them.
    final raised = useRef(start);
    SheetHeight shareOf(SheetHeight height) =>
        isLow && height == SheetHeight.half ? raised.value : height;
    final peek = min(context.sizes.sheetPeek, full * 0.75);
    void moveTo(SheetHeight height, {bool animate = true}) =>
        controller.snapToState(
          _stateOf(stops.contains(height) ? height : stops.last),
          animate: animate && !reduceMotion,
        );
    final wasMeasured = useRef(false);
    useEffect(() {
      if (page.value == null || wasMeasured.value) return null;
      wasMeasured.value = true;
      // It is still on its way up, and must not shrink in sight.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) moveTo(height.value, animate: false);
      });
      return null;
    }, [page.value]);
    final wasLow = useRef(isLow);
    useEffect(() {
      if (wasLow.value == isLow) return null;
      wasLow.value = isLow;
      if (height.value == SheetHeight.peek) return null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) moveTo(raised.value);
      });
      return null;
    }, [isLow]);
    final low = min(screen * halfFraction, full + context.spacing.sm);
    final covered = switch (height.value) {
      SheetHeight.peek => peek,
      SheetHeight.half => low,
      SheetHeight.full => min(screen * halfFraction, full),
    };
    useEffect(() {
      if (kind == DrawerKind.page || !isOnTop) return null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) DrawerHeights.coveredOf(context)?.value = covered;
      });
      return null;
    }, [isOnTop, covered]);
    // Where its top is at every frame, for what floats just above it.
    useEffect(() {
      if (kind == DrawerKind.page || !isOnTop) return null;
      final top = DrawerHeights.topOf(context);
      if (top == null) return null;
      void follow() => top.value = controller.value * screen;
      Listenable? moves;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        moves = controller.progressListenable?..addListener(follow);
        follow();
      });
      return () => moves?.removeListener(follow);
    }, [isOnTop, screen]);
    // How high it rests, for the drawer below it.
    final rests = switch (height.value) {
      SheetHeight.peek => peek,
      SheetHeight.half => low,
      SheetHeight.full => full,
    };
    useEffect(() {
      Listenable? moves;
      void tell() {
        if (ModalRoute.of(context) case final DrawerRoute<dynamic> route) {
          // Pulled down, a page gives way a little and shows what is behind.
          final now = controller.value * screen;
          route.reaches(
            kind == DrawerKind.page && now < rests - _still ? now : rests,
          );
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        if (kind == DrawerKind.page) {
          moves = controller.progressListenable?..addListener(tell);
        }
        tell();
      });
      return () => moves?.removeListener(tell);
    }, [rests, screen]);
    final wasCovered = useRef(false);
    useEffect(() {
      if (!isOnTop) {
        wasCovered.value = true;
        return null;
      }
      if (kind == DrawerKind.page || shared == null) return null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        // It comes back no higher than the drawer that covered it, or it
        // would jump up from behind that one.
        if (wasCovered.value && height.value.index > shared.value.index) {
          moveTo(shared.value, animate: false);
        }
        shared.value = shareOf(height.value);
      });
      return null;
    }, [isOnTop]);
    final sheet = Stack(
      clipBehavior: Clip.none,
      children: [
        GlassModalSheet(
          controller: controller,
          initialState: _stateOf(start),
          mode: stops.contains(SheetHeight.peek)
              ? GlassSheetMode.persistent
              : GlassSheetMode.dismissible,
          detents: {
            for (final stop in stops)
              switch (stop) {
                SheetHeight.peek => GlassSheetDetent.small,
                SheetHeight.half => GlassSheetDetent.medium,
                SheetHeight.full => GlassSheetDetent.large,
              },
          },
          // The package looks at the lower heights also when they are no stops.
          halfSize: stops.contains(SheetHeight.half)
              // Half a sheet floats above the edge of the screen.
              ? low
              : peek,
          // Stays below the settings button.
          fullSize: full,
          peekSize: peek,
          // Glass here would also lose touches on iOS: the globe is a native
          // view, the blur over it is another one, and it goes away when the
          // sheet is full. A finger that is still down on it is never reported
          // as lifted.
          surfaceStyle: GlassSurfaceStyle.solid,
          expandedColor: context.colorScheme.surfaceContainerLow,
          expandedDarkColor: context.colorScheme.surfaceContainerLow,
          // Only the cross closes it. A drawer that goes away by accident
          // takes along what it showed.
          dismissible: false,
          // Lets [_SheetDrags] keep a drag for the content.
          suppressInteractionOnChildren: true,
          // Its own handle speaks English to screen readers.
          showDragIndicator: false,
          onStateChanged: (state) {
            final now = switch (state) {
              // It never hides: only the cross takes it away.
              GlassSheetState.hidden ||
              GlassSheetState.peek => SheetHeight.peek,
              GlassSheetState.half => SheetHeight.half,
              GlassSheetState.full => SheetHeight.full,
            };
            height.value = now;
            if (!isLow && now != SheetHeight.peek) raised.value = now;
            if (kind == DrawerKind.map && isOnTop) {
              shared?.value = shareOf(now);
            }
          },
          child: NotificationListener<Notification>(
            onNotification: (notification) {
              switch (notification) {
                case SheetHeightRequest(:final height):
                  moveTo(height);
                case _PageHeight(height: null):
                  // It is up already, and moves in sight from here on.
                  wasMeasured.value = true;
                  page.value = null;
                case _PageHeight(:final double height):
                  if ((height - (page.value ?? 0)).abs() > 0.5) {
                    page.value = height;
                  }
                default:
                  return false;
              }
              return true;
            },
            // The package pulls the sheet up whenever something in it gets
            // focus. With its focus attached outside the sheet, only
            // [SheetHeightRequest] moves it.
            child: Focus(
              parentNode: FocusScope.of(context),
              canRequestFocus: false,
              skipTraversal: true,
              child: OverGlobe(
                child: Material(
                  type: MaterialType.transparency,
                  child: _WhenOnTop(
                    isOnTop: isOnTop,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: _OnScreen(
                            full: full,
                            room: switch (kind) {
                              // It is never lowered, so that it can have all
                              // the room it may need from the start.
                              DrawerKind.page => screen * fullFraction,
                              DrawerKind.map => null,
                            },
                            child: _SheetDrags(
                              height: height.value,
                              child: switch (kind) {
                                DrawerKind.page => _DrawnControls(child: child),
                                DrawerKind.map => child,
                              },
                            ),
                          ),
                        ),
                        PositionedDirectional(
                          start: 0,
                          end: 0,
                          child: switch (kind) {
                            DrawerKind.map => _Handle(
                              height: height.value,
                              stops: stops,
                              onChanged: moveTo,
                            ),
                            DrawerKind.page => const _Grabber(),
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
    return switch (kind) {
      DrawerKind.map => _HoldsFloating(
        child: Overlay.wrap(clipBehavior: Clip.none, child: sheet),
      ),
      DrawerKind.page => sheet,
    };
  }

  static GlassSheetState _stateOf(SheetHeight height) => switch (height) {
    SheetHeight.peek => GlassSheetState.peek,
    SheetHeight.half => GlassSheetState.half,
    SheetHeight.full => GlassSheetState.full,
  };
}

/// Says that there is a [GlassSheet] for [FloatsOverSheet] to float over.
class _HoldsFloating extends InheritedWidget {
  const new({required super.child});

  @override
  bool updateShouldNotify(_HoldsFloating oldWidget) => false;
}

/// Keeps [child] at the bottom of the window, over the [GlassSheet] around it
/// and not on it. Without such a sheet, it stays where it is.
///
/// For native controls: iOS cuts one that lies on the sheet to the sheet's
/// round corners, and draws that cut again, as large as the screen and without
/// the graphics chip, for every frame in which the sheet moves.
class FloatsOverSheet extends HookWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// What floats.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final portal = useMemoized(() => OverlayPortalController()..show());
    if (context.getInheritedWidgetOfExactType<_HoldsFloating>() == null) {
      return child;
    }
    return OverlayPortal(
      controller: portal,
      overlayChildBuilder: (context) => Align(
        alignment: Alignment.bottomCenter,
        // As far from the edges as half a sheet.
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.spacing.sm,
            0,
            context.spacing.sm,
            context.spacing.sm,
          ),
          child: OverGlobe(
            child: Material(type: MaterialType.transparency, child: child),
          ),
        ),
      ),
    );
  }
}

/// Draws Apple's controls with Flutter in a page that slides over the globe,
/// except for the round buttons at its top.
///
/// On iPhone each native control is a view of its own, laid over the app.
/// While a page slides, scrolls or brings up the keyboard, every one of them
/// is moved in step with the frame, which makes the page lag; and one that is
/// replaced, as when a form switches from a visa to a permit, is empty for a
/// moment. Drawn ones have neither problem. The one or two buttons at the top
/// stay in place and are not replaced, so they can be Apple's.
class _DrawnControls extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => UiStyleOverride(
      style: UiStyle.appleDrawn,
      buttons: UiStyle.apple,
      child: child,
    ),
    UiStyle.appleDrawn || UiStyle.material => child,
  };
}

/// Decides whether a drag on [child] scrolls or moves the sheet, where the
/// package decides otherwise:
///
/// - Once a list is scrolled, a drag that starts on it stays with the list. The
///   package lets it lower the sheet as soon as the list is back at its top,
///   and lowers a half sheet at once.
/// - A drag next to the list moves the sheet, scrolled or not.
class _SheetDrags extends HookWidget {
  const new({required this.height, required this.child});

  /// How far a finger moves before the package decides.
  // not-a-token: how far a drag goes before it counts, not a size
  static const double _undecided = 10;

  final SheetHeight height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final list = useRef<ScrollableState?>(null);
    final drag = useRef<_Drag?>(null);
    return NotificationListener<OverscrollNotification>(
      // The package starts to move the sheet when it hears of one.
      onNotification: (_) => drag.value?.isKept ?? false,
      child: NotificationListener<ScrollMetricsNotification>(
        onNotification: (notification) {
          if (notification.metrics.axis == Axis.vertical) {
            list.value = Scrollable.maybeOf(notification.context);
          }
          return false;
        },
        child: Listener(
          onPointerDown: (event) {
            final scrollable = list.value;
            if (scrollable == null || !scrollable.mounted) return;
            final isOnList = switch (scrollable.context.findRenderObject()) {
              final RenderBox box => box.size.contains(
                box.globalToLocal(event.position),
              ),
              _ => false,
            };
            drag.value = isOnList ? (start: event, isKept: false) : null;
            // What the package last heard of the list says who gets the drag.
            // Next to the list there is nothing to scroll.
            ScrollMetricsNotification(
              metrics: isOnList
                  ? scrollable.position.copyWith()
                  : scrollable.position.copyWith(
                      minScrollExtent: 0,
                      maxScrollExtent: 0,
                      pixels: 0,
                    ),
              context: scrollable.context,
            ).dispatch(context);
          },
          onPointerMove: (event) {
            final now = drag.value;
            final position = list.value?.position;
            if (now == null || position == null) return;
            final moved = event.position - now.start.position;
            final isKept =
                now.isKept ||
                position.pixels > position.minScrollExtent &&
                    moved.dy.abs() > _undecided &&
                    moved.dy.abs() > moved.dx.abs() &&
                    (height == SheetHeight.full || moved.dy > 0);
            if (!isKept) return;
            drag.value = (start: now.start, isKept: true);
            InteractionNotification(now.start).dispatch(context);
          },
          child: child,
        ),
      ),
    );
  }
}

/// A finger that went down on a list, and whether the list keeps its drag.
typedef _Drag = ({PointerDownEvent start, bool isKept});

/// Takes [child] away from the keyboard and from screen readers while another
/// drawer covers it.
class _WhenOnTop extends StatelessWidget {
  const new({required this.isOnTop, required this.child});

  final bool isOnTop;
  final Widget child;

  @override
  Widget build(BuildContext context) => ExcludeFocus(
    excluding: !isOnTop,
    child: ExcludeSemantics(excluding: !isOnTop, child: child),
  );
}

/// When full, the sheet sinks below the edge of the screen to hide its lower
/// corners. This keeps [child] above that edge, and equally wide.
class _OnScreen extends StatelessWidget {
  const new({required this.full, required this.room, required this.child});

  /// How much of a full sheet is above the edge.
  final double full;

  /// How high [child] may be. `null` for as high as the sheet is now.
  final double? room;

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Padding(
      padding: EdgeInsets.only(bottom: max(0, constraints.maxHeight - full)),
      child: OverflowBox(
        alignment: Alignment.topCenter,
        minWidth: 0,
        minHeight: 0,
        maxHeight: room,
        child: _TouchedFromEdge(
          child: SizedBox(
            // The sheet gets wider when it is full. Its text must not wrap
            // in other places because of that.
            width: MediaQuery.sizeOf(context).width - 2 * context.spacing.sm,
            child: child,
          ),
        ),
      ),
    ),
  );
}

/// Takes a touch next to [child] for one on its side. A full sheet is wider
/// than what lies on it, and a swipe back starts at the edge of the screen.
class _TouchedFromEdge extends SingleChildRenderObjectWidget {
  const new({required Widget super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderTouchedFromEdge();
}

class _RenderTouchedFromEdge extends RenderProxyBox {
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) =>
      super.hitTest(
        result,
        // Its right edge is already outside.
        position: Offset(
          clampDouble(position.dx, 0, size.width - 1),
          position.dy,
        ),
      );
}

/// Keeps the taps on [child] when it floats over the globe. In browsers the
/// globe is a page of its own that would take every tap, also those on what
/// floats over it.
class OverGlobe extends StatelessWidget {
  /// Wraps [child].
  const new({required this.child, super.key});

  /// What floats over the globe.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      kIsWeb ? PointerInterceptor(child: child) : child;
}

/// Lets screen readers and the keyboard change the height of the sheet, as a
/// control with a value that can be raised and lowered.
class _Handle extends StatelessWidget {
  const new({
    required this.height,
    required this.stops,
    required this.onChanged,
  });

  final SheetHeight height;

  /// The heights it can have, from low to high.
  final List<SheetHeight> stops;
  final ValueChanged<SheetHeight> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String labelOf(SheetHeight height) => switch (height) {
      SheetHeight.peek => l10n.sheetPeek,
      SheetHeight.half => l10n.sheetHalf,
      SheetHeight.full => l10n.sheetFull,
    };
    final higher = stops.where((stop) => stop.index > height.index).firstOrNull;
    final lower = stops.where((stop) => stop.index < height.index).lastOrNull;
    return Semantics(
      container: true,
      label: l10n.sheetHandleLabel,
      value: labelOf(height),
      increasedValue: higher == null ? null : labelOf(higher),
      decreasedValue: lower == null ? null : labelOf(lower),
      onIncrease: higher == null ? null : () => onChanged(higher),
      onDecrease: lower == null ? null : () => onChanged(lower),
      child: CallbackShortcuts(
        bindings: {
          if (higher != null)
            const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                onChanged(higher),
          if (lower != null)
            const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                onChanged(lower),
        },
        child: Focus(
          child: Builder(
            builder: (context) =>
                _Grabber(isFocused: Focus.of(context).hasPrimaryFocus),
          ),
        ),
      ),
    );
  }
}

/// Shows that the sheet can be dragged.
class _Grabber extends StatelessWidget {
  const new({this.isFocused = false});

  final bool isFocused;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: SizedBox(
      height: context.sizes.sheetGrip,
      child: Center(
        child: DecoratedBox(
          decoration: ShapeDecoration(
            shape: const StadiumBorder(),
            color: isFocused
                ? context.colorScheme.primary
                : context.colorScheme.outline,
          ),
          child: SizedBox(
            width: context.sizes.sheetHandleWidth,
            height: context.sizes.sheetHandleThickness,
          ),
        ),
      ),
    ),
  );
}

/// An opaque panel with [child] on it, like a [GlassSheet] that does not move.
class SolidPanel extends StatelessWidget {
  /// Creates a panel.
  const new({required this.child, this.radius, super.key});

  /// Content of the panel.
  final Widget child;

  /// Radius of the corners, `context.radii.sheet` when not given.
  final double? radius;

  @override
  Widget build(BuildContext context) => OverGlobe(
    child: Material(
      color: context.colorScheme.surfaceContainerLow,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(radius ?? context.radii.sheet),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    ),
  );
}

/// A round glass button with an icon.
class GlassIconButton extends StatelessWidget {
  /// Creates a button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.size,
    super.key,
  });

  /// The icon.
  final AppIcon icon;

  /// Width and height where Apple does not draw it; `context.sizes.control`
  /// without it.
  final double? size;

  /// Screen reader label and tooltip.
  final String label;

  /// Called on tap.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => AdaptiveIconButton(
      icon: icon,
      label: label,
      onPressed: onPressed,
    ),
    UiStyle.appleDrawn || UiStyle.material => Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: OverGlobe(
        child: GlassButton(
          icon: Icon(icon.of(context)),
          iconColor: context.colorScheme.onSurface,
          label: label,
          width: size ?? context.sizes.control,
          height: size ?? context.sizes.control,
          quality: GlassQuality.standard,
          settings: _tinted(context),
          onTap: onPressed,
        ),
      ),
    ),
  };
}

/// Tabs in a floating bar of glass, with a round button for [action] next to
/// it.
class GlassTabs<T extends Enum> extends StatelessWidget {
  /// Creates the tabs.
  new({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.iconOf,
    required this.onChanged,
    required this.action,
    required this.actionLabel,
    required this.onAction,
    super.key,
  }) : assert(values.contains(selected), 'selected must be in values');

  /// In points of a font: the symbols come out a little larger.
  // not-a-token: the symbol size iOS's own tab bar uses
  static const double _nativeIconSize = 15;

  // not-a-token: the size of the titles in iOS's own tab bar
  static const double _nativeTitleSize = 10;

  /// What iOS keeps free at the ends of the glass, and around a title.
  // not-a-token: the room iOS leaves in its own tab bar
  static const double _nativeTitleInset = 16;

  /// Height that iOS gives its tab bar, and the glass in it. It leaves
  /// [_nativeInsetOf] free at the sides and below.
  // not-a-token: the height iOS gives its own tab bar
  static const double _nativeHeight = 97;
  // not-a-token: the height of the glass in iOS's own tab bar
  static const double _nativeBar = 62;

  /// Less on an iPad. This asks for the screen, not the window, which can be
  /// as narrow as a phone there.
  static double _nativeInsetOf(BuildContext context) {
    final display = View.of(context).display;
    final screen = display.size / display.devicePixelRatio;
    return screen.shortestSide < 600 ? 21 : 10;
  }

  /// The choices.
  final List<T> values;

  /// The current choice.
  final T selected;

  /// Text of a choice.
  final String Function(T value) labelOf;

  /// Icon of a choice.
  final AppIcon Function(T value) iconOf;

  /// Called with the new choice.
  final ValueChanged<T> onChanged;

  /// Icon of the round button.
  final AppIcon action;

  /// Screen reader label of the round button.
  final String actionLabel;

  /// Called when the round button is tapped.
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // What scrolls below fades out, so it does not compete with the
        // labels. It can still be tapped.
        SizedBox(
          height: context.mapTokens.tabBarHeight,
          width: double.infinity,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.55],
                  colors: [
                    scheme.surfaceContainerLow.withValues(alpha: 0),
                    scheme.surfaceContainerLow,
                  ],
                ),
              ),
            ),
          ),
        ),
        FloatsOverSheet(
          child: switch (UiStyle.of(context)) {
            UiStyle.apple when hasNativeControls => Padding(
              // The native bar brings its own space.
              padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
              child: _native(context, scheme),
            ),
            UiStyle.apple ||
            UiStyle.appleDrawn ||
            UiStyle.material => MediaQuery.withClampedTextScaling(
              // As in Apple's tab bars, the bar does not grow with the text.
              maxScaleFactor: 1.2,
              child: _drawn(context, scheme),
            ),
          },
        ),
      ],
    );
  }

  /// Apple's own bar, which follows the system's settings for glass.
  Widget _native(BuildContext context, ColorScheme scheme) {
    final margin = context.spacing.smPlus;
    final gap = context.spacing.sm;
    List<CNTabBarItem> tabs({String space = ''}) => [
      for (final value in values)
        CNTabBarItem(
          label: '$space${labelOf(value)}$space',
          semanticLabel: labelOf(value),
          icon: CNSymbol(iconOf(value).sfSymbol, size: _nativeIconSize),
        ),
    ];
    Widget bar({required bool withAction, String space = ''}) => Unclipped(
      child: CNTabBar(
        items: [
          ...tabs(space: space),
          if (withAction)
            CNTabBarItem(
              semanticLabel: actionLabel,
              icon: CNSymbol(action.sfSymbol, size: _nativeIconSize),
              onPressed: onAction,
            ),
        ],
        split: withAction,
        shrinkCentered: false,
        // A bar that goes away under other drawers plays its entrance again
        // when it comes back.
        autoHideOnModal: false,
        autoHideOnPageTransition: false,
        tint: scheme.onSurface,
        currentIndex: values.indexOf(selected),
        onTap: (index) => onChanged(values[index]),
      ),
    );
    if (context.theme.platform == TargetPlatform.macOS) {
      return bar(withAction: true);
    }
    // The package's own button next to the tabs is an oval. This one is as
    // high as the bar.
    final inset = _nativeInsetOf(context);
    final free = _nativeHeight - _nativeBar - inset;
    return Padding(
      padding: EdgeInsets.only(top: free),
      child: SizedBox(
        height: _nativeHeight - free,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: margin - inset,
              right: margin + _nativeBar + gap - inset,
              // Sticks out, so that touches above the glass go to the list.
              top: -free,
              bottom: 0,
              child: LayoutBuilder(
                builder: (context, constraints) => bar(
                  withAction: false,
                  space: _spaceFor(context, constraints.maxWidth - 2 * inset),
                ),
              ),
            ),
            Positioned(
              right: margin,
              bottom: inset,
              width: _nativeBar,
              height: _nativeBar,
              child: Unclipped(
                child: CNButton.icon(
                  autoHideOnModal: false,
                  // not-a-token: the symbol size of iOS's own bar buttons
                  icon: CNSymbol(action.sfSymbol, size: 17),
                  semanticLabel: actionLabel,
                  onPressed: onAction,
                  config: const CNButtonConfig(
                    width: _nativeBar,
                    minHeight: _nativeBar,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// What to put on both sides of every title so that the glass gets [width].
  ///
  /// iOS makes the glass only as wide as the titles need, and has no setting
  /// for it. Titles that need more than there is are cut off, so this stops
  /// just before.
  String _spaceFor(BuildContext context, double width) {
    const space = '\u00a0';
    double widthOf(String text) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          // Bold, as the titles are with that accessibility setting.
          style: context.textTheme.labelSmall?.copyWith(
            fontSize: _nativeTitleSize,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    final longest = values.map(labelOf).map(widthOf).fold<double>(0, max);
    final room =
        (width - _nativeTitleInset) / values.length - _nativeTitleInset;
    final free = (room - longest) / 2;
    return space * max(0, (free / widthOf(space)).floor());
  }

  Widget _drawn(BuildContext context, ColorScheme scheme) {
    final style = context.textTheme.labelSmall?.copyWith(
      // As in Apple's bar, so that the longest word keeps clear of the oval.
      fontSize: context.mapTokens.tabLabelSize,
      fontWeight: FontWeight.w600,
    );
    return GlassTabBar.bottom(
      tabs: [
        for (final value in values)
          GlassTab(
            icon: Icon(iconOf(value).of(context)),
            label: labelOf(value),
          ),
      ],
      selectedIndex: values.indexOf(selected),
      onTabSelected: (index) => onChanged(values[index]),
      extraButton: GlassTabBarExtraButton(
        icon: Icon(action.of(context)),
        label: actionLabel,
        onTap: onAction,
        iconColor: scheme.onSurface,
      ),
      quality: GlassQuality.standard,
      settings: _tinted(context),
      indicatorColor: scheme.onSurface.withValues(
        alpha: context.mapTokens.tabIndicatorOpacity,
      ),
      horizontalPadding: 16,
      verticalPadding: 16,
      iconSize: context.mapTokens.tabIconSize,
      iconLabelSpacing: 2,
      selectedIconColor: scheme.onSurface,
      selectedLabelColor: scheme.onSurface,
      unselectedIconColor: scheme.onSurfaceVariant,
      unselectedLabelColor: scheme.onSurfaceVariant,
      selectedLabelStyle: style,
      unselectedLabelStyle: style,
    );
  }
}

LiquidGlassSettings _tinted(BuildContext context) => LiquidGlassSettings(
  glassColor: context.colorScheme.surfaceContainerHigh.withValues(
    alpha: context.mapTokens.glassTintOpacity,
  ),
  blur: 12,
);
