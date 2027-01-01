import 'package:app_responsive/app_responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What a drawer is for.
enum DrawerKind {
  /// It is about what the globe shows, so both stay in use: the drawer rests
  /// at one of three heights.
  map,

  /// It covers the globe, until its cross closes it.
  page,
}

/// Whether drawers stand beside the globe instead of coming up over it: on
/// wide windows, and on a phone on its side, which has no height for them.
bool drawersStandAside(BuildContext context) {
  final window = WindowClass.ofSize(MediaQuery.sizeOf(context));
  return switch ((window.width, window.height)) {
    (WindowWidthClass.compact, _) => false,
    (WindowWidthClass.medium, WindowHeightClass.compact) => true,
    (WindowWidthClass.medium, _) => false,
    (
      WindowWidthClass.expanded ||
          WindowWidthClass.large ||
          WindowWidthClass.extraLarge,
      _,
    ) =>
      true,
  };
}

/// The height at which the drawer on top rests, for the globe and for the
/// next drawer. Goes around the navigator that holds the drawers.
class DrawerHeights extends InheritedNotifier<ValueNotifier<SheetHeight>> {
  /// Shares [notifier].
  const new({
    required ValueNotifier<SheetHeight> super.notifier,
    required super.child,
    this.covered,
    this.top,
    super.key,
  });

  /// Gets how many pixels of the globe the drawer on top covers, but never
  /// more than half the screen.
  final ValueNotifier<double?>? covered;

  /// Gets where the top of the drawer on top is, in pixels from the bottom
  /// of the screen, at every frame of a drag or a move. `null` until a drawer
  /// for the map says.
  final ValueNotifier<double?>? top;

  /// The shared height, without listening to it. `null` outside.
  static ValueNotifier<SheetHeight>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<DrawerHeights>()?.notifier;

  /// The shared [covered], without listening to it. `null` outside.
  static ValueNotifier<double?>? coveredOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<DrawerHeights>()?.covered;

  /// The shared [top], without listening to it. `null` outside.
  static ValueNotifier<double?>? topOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<DrawerHeights>()?.top;
}

/// A page of the app: a drawer that comes up over the one before.
class DrawerPage<T> extends Page<T> {
  /// Creates the page.
  const new({
    required this.kind,
    required this.child,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  /// What it is for.
  final DrawerKind kind;

  /// What lies on the drawer.
  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) => DrawerRoute(this);
}

/// Brings up a [DrawerPage].
///
/// Drawers keep all they hold while others cover them, but get out of sight.
/// Only their cross closes them, and what the platform has for going back.
/// Nothing lies between a [DrawerKind.map] drawer and the globe, so the globe
/// can still be touched.
class DrawerRoute<T> extends PageRoute<T> {
  /// Creates the route.
  new(DrawerPage<T> page) : super(settings: page);

  /// How long a drawer takes to come or go: `context.motion.sheet` of the
  /// navigator's theme.
  Duration get duration =>
      navigator?.context.motion.sheet ?? AppMotion.regular.sheet;

  // The curve of Apple's sheets.
  static const Curve _coming = Cubic(0.32, 0.72, 0, 1);

  // Starts slow, so that it is seen to slide: what lies below often looks the
  // same, and the first frames may be late.
  static const Curve _going = Curves.fastOutSlowIn;

  DrawerPage<T>? get _page => switch (settings) {
    final DrawerPage<T> page => page,
    _ => null,
  };

  /// How far a [DrawerKind.map] drawer has come up over this one, also when a
  /// [DrawerKind.page] lies between them.
  final ProxyAnimation _covered = ProxyAnimation();

  /// How far a [DrawerKind.page] has come up right over this one. Without any,
  /// its parent has to say so: a proxy without a parent keeps its last value.
  final ProxyAnimation _under = ProxyAnimation();

  /// How high the drawer reaches, in pixels. 0 until it says.
  final ProxyAnimation _reach = ProxyAnimation();

  /// The [_reach] of the drawer right over this one, or the last that was.
  final ProxyAnimation _reachOver = ProxyAnimation();

  /// Tells how high the drawer reaches: [pixels] from the bottom of the window.
  /// One that lies all behind a page then gets out of the way.
  void reaches(double pixels) {
    if (_reach.value != pixels) _reach.parent = AlwaysStoppedAnimation(pixels);
  }

  /// Whether a page hides all of this drawer. Painting it costs as much as if
  /// it were in sight, and each native control in it splits what is painted
  /// over it into more layers: lists on the page would lag.
  bool get _isHidden =>
      _under.isCompleted &&
      _reach.value > 0 &&
      _reachOver.value >= _reach.value;

  /// Whether the drawer that comes up over this one ends below its top. This
  /// one then slides away: it would vanish from above the other otherwise.
  bool get _sticksOut =>
      _reachOver.value > 0 && _reach.value > _reachOver.value + _tolerance;

  // not-a-token: when two heights are the same, not something anyone sees
  static const double _tolerance = 1;

  @override
  void didChangeNext(Route<dynamic>? nextRoute) {
    super.didChangeNext(nextRoute);
    _follow(nextRoute);
  }

  @override
  void didPopNext(Route<dynamic> nextRoute) {
    super.didPopNext(nextRoute);
    _follow(null);
  }

  void _follow(Route<dynamic>? next) {
    switch (next) {
      case DrawerRoute(
        _page: DrawerPage(kind: DrawerKind.page),
        :final _covered,
        :final _reach,
        :final animation,
      ):
        this._covered.parent = _covered;
        _under.parent = animation;
        _reachOver.parent = _reach;
      case DrawerRoute(:final _reach):
        _covered.parent = secondaryAnimation;
        _under.parent = kAlwaysDismissedAnimation;
        _reachOver.parent = _reach;
      case _:
        // The one that goes away still says how high it reaches.
        _covered.parent = secondaryAnimation;
        _under.parent = kAlwaysDismissedAnimation;
    }
  }

  @override
  bool get opaque => false;

  @override
  bool get maintainState => true;

  @override
  bool get barrierDismissible => true;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => duration;

  /// Whether the drawer below has to get out of sight: a lower drawer on top
  /// would leave it visible. A [DrawerKind.page] dims it instead.
  @override
  bool canTransitionTo(TransitionRoute<dynamic> nextRoute) =>
      switch (nextRoute) {
        DrawerRoute(:final _page) => _page?.kind == DrawerKind.map,
        _ => false,
      };

  @override
  Widget buildModalBarrier() => switch (_page?.kind) {
    DrawerKind.page => _Dim(
      shown: animation ?? kAlwaysCompleteAnimation,
      covered: _covered,
    ),
    DrawerKind.map || null => const SizedBox.shrink(),
  };

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => switch (_page) {
    final DrawerPage<T> page => AppDrawer(kind: page.kind, child: page.child),
    null => const SizedBox.shrink(),
  };

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final screen = MediaQuery.heightOf(context);
    final isAside = drawersStandAside(context);
    return AnimatedBuilder(
      animation: Listenable.merge([
        animation,
        _covered,
        _under,
        _reach,
        _reachOver,
      ]),
      builder: (context, child) {
        // No farther than it reaches: a low one would else be out of sight
        // long before the animation ends.
        final way = isAside || _reach.value <= 0 ? 1 : _reach.value / screen;
        return FractionalTranslation(
          translation: Offset(
            0,
            (reduceMotion ? 0 : (1 - _eased(animation)) * way) +
                switch (_page?.kind) {
                  // It may be higher than the one that comes.
                  DrawerKind.page when !reduceMotion && !_isHidden => _eased(
                    _covered,
                  ),
                  DrawerKind.map
                      when !reduceMotion &&
                          !_isHidden &&
                          !_covered.isCompleted &&
                          _sticksOut =>
                    _sinking(_covered) * way,
                  // Out of sight, but still there: native controls that leave
                  // the tree play their entrance again when they come back.
                  DrawerKind.page ||
                  DrawerKind.map ||
                  // not-a-token: a share of the drawer's height, not a size
                  null => _covered.isCompleted || _isHidden ? 1 : 0,
                },
          ),
          child: child,
        );
      },
      child: reduceMotion
          ? FadeTransition(opacity: animation, child: child)
          : child,
    );
  }

  /// Starts slow when it goes: how high the other one is, is only known a few
  /// frames after that one has set off. Comes back as fast as the other goes.
  static double _sinking(Animation<double> animation) =>
      animation.status == AnimationStatus.reverse
      ? _eased(animation)
      : Curves.easeInOut.transform(animation.value);

  /// Comes like Apple's sheets, and goes with a softer start.
  static double _eased(Animation<double> animation) =>
      (animation.status == AnimationStatus.reverse ? _going.flipped : _coming)
          .transform(animation.value);
}

/// Darkens the globe behind a [DrawerKind.page] and keeps touches from it.
class _Dim extends StatelessWidget {
  const new({required this.shown, required this.covered});

  final Animation<double> shown;

  /// How far a [DrawerKind.map] drawer has come up over the page.
  final Animation<double> covered;

  @override
  Widget build(BuildContext context) => drawersStandAside(context)
      ? const SizedBox.shrink()
      : AnimatedBuilder(
          animation: covered,
          builder: (context, barrier) => covered.isCompleted
              ? const SizedBox.shrink()
              : Opacity(opacity: 1 - covered.value, child: barrier),
          child: FadeTransition(
            opacity: shown,
            child: ModalBarrier(
              color: Theme.of(context).colorScheme.scrim
                  .withValues(alpha: context.opacities.scrim),
              dismissible: false,
            ),
          ),
        );
}
