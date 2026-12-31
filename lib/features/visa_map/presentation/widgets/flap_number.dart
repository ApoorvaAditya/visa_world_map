import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A figure on a tile, and whether it only fills the number up.
typedef _Figure = ({String text, bool isPadding});

/// A number on split-flap tiles, like a departures board. When it changes,
/// each tile that changes flips through a few figures up to its new one, the
/// first tile a little ahead of the next. Tiles that stay the same stay still.
/// With reduced motion, the changed figures fade instead.
///
/// A number that changes again before it has landed goes on from the flap that
/// is falling: nothing jumps, and it lands once, on the latest number.
///
/// Every flap that lands ticks, unless another drawer covers the number. The
/// system plays the tick, so it is silent when the phone is.
///
/// It says nothing to screen readers: whatever shows it says the number in
/// words.
class FlapNumber extends HookWidget {
  /// Shows [text], such as "057", in [style] on tiles.
  const new(this.text, {required this.style, this.padding = 0, super.key});

  /// Its figures, as the language writes them.
  final String text;

  /// How the figures look. Its size sets the size of the tiles.
  final TextStyle? style;

  /// How many figures at the start only fill it up to its length. They are
  /// dimmer than the number itself.
  final int padding;

  /// The tick of a wheel, which only iOS has. Elsewhere the click of a button.
  static SystemSoundType get _sound =>
      defaultTargetPlatform == TargetPlatform.iOS
      ? SystemSoundType.tick
      : SystemSoundType.click;

  @override
  Widget build(BuildContext context) {
    final motion = context.motion;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final figures = [
      for (final (index, figure) in text.characters.indexed)
        (text: figure, isPadding: index < padding),
    ];
    final flips = useRef([for (final figure in figures) _Flips.still(figure)]);
    final controller = useAnimationController();
    final isInSight = ModalRoute.isCurrentOf(context) ?? true;
    final landed = useRef(0);
    useEffect(() {
      if (reduceMotion || !isInSight) return null;
      void tick() {
        final now = (controller.duration ?? Duration.zero) * controller.value;
        final count = flips.value.fold(
          0,
          (count, flips) => count + flips.landedAt(now),
        );
        // Flaps that land in the same frame make one sound.
        if (count > landed.value) SystemSound.play(_sound).ignore();
        landed.value = count;
      }

      controller.addListener(tick);
      return () => controller.removeListener(tick);
    }, [reduceMotion, isInSight]);
    useEffect(() {
      final now = (controller.duration ?? Duration.zero) * controller.value;
      final next = [
        for (final (index, figure) in figures.indexed)
          switch (flips.value.elementAtOrNull(index)) {
            null => _Flips.still(figure),
            final before => before.goingTo(
              figure,
              now: now,
              flip: motion.flip,
              wait: reduceMotion ? Duration.zero : motion.flipStagger * index,
              isDirect: reduceMotion,
            ),
          },
      ];
      flips.value = next;
      landed.value = 0;
      final end = next.fold(
        Duration.zero,
        (end, flips) => flips.end > end ? flips.end : end,
      );
      if (end == Duration.zero) return null;
      controller
        ..duration = end
        // Not run for a flip that another number interrupts.
        ..forward(from: 0)
            .then((_) => HapticFeedback.lightImpact().ignore())
            .ignore();
      return null;
    }, [text, padding]);
    final elapsed =
        (controller.duration ?? Duration.zero) * useAnimation(controller);
    // Large as it is. More would push the tabs out of sight.
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    final fontSize = scaler.scale(style?.fontSize ?? 36);
    final look = (style ?? const TextStyle()).copyWith(
      fontSize: fontSize * 1.04,
      fontWeight: FontWeight.w800,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return ExcludeSemantics(
      // Figures read left to right in every language.
      child: Directionality(
        textDirection: TextDirection.ltr,
        // Wraps rather than overflows where a long number meets large text.
        child: Wrap(
          spacing: fontSize * 0.1,
          runSpacing: fontSize * 0.1,
          children: [
            for (final flips in flips.value)
              if (flips.at(elapsed) case (
                :final from,
                :final to,
                :final turned,
              ))
                _Tile(
                  from: from,
                  to: to,
                  progress: turned,
                  reduceMotion: reduceMotion,
                  style: look,
                  height: fontSize * 1.36,
                  width: fontSize * 0.8,
                ),
          ],
        ),
      ),
    );
  }
}

/// The figures one tile flips through, and when.
class _Flips {
  const new _({required this.path, required this.begin, required this.flip});

  /// A tile that shows [figure] and does not move.
  new still(_Figure figure)
    : this._(path: [figure], begin: Duration.zero, flip: Duration.zero);

  /// How many figures it goes past on its way to a new one.
  static const int _between = 3;

  /// What it shows, in order. The last one stays.
  final List<_Figure> path;

  /// When the first flap starts to fall. Before 0 for one that was falling
  /// when the number changed.
  final Duration begin;

  /// How long one flap falls. The last one takes twice as long.
  final Duration flip;

  /// When the last flap has landed.
  Duration get end =>
      path.length < 2 ? Duration.zero : begin + flip * path.length;

  /// How long the flap from figure [index] to the next one falls.
  Duration _timeOf(int index) => index == path.length - 2 ? flip * 2 : flip;

  /// The flap that falls at [time], and how far it has turned, from 0 to 1.
  ({int index, double turned}) _flapAt(Duration time) {
    var left = time - begin;
    if (left <= Duration.zero) return (index: 0, turned: 0);
    for (var index = 0; index < path.length - 1; index++) {
      final length = _timeOf(index);
      if (left < length) {
        return (
          index: index,
          turned: left.inMicroseconds / length.inMicroseconds,
        );
      }
      left -= length;
    }
    return (index: path.length - 1, turned: 0);
  }

  /// How many flaps have landed at [time].
  int landedAt(Duration time) => _flapAt(time).index;

  /// What the tile shows at [time].
  ({_Figure from, _Figure to, double turned}) at(Duration time) {
    final (:index, :turned) = _flapAt(time);
    return (
      from: path[index],
      to: path[math.min(index + 1, path.length - 1)],
      turned: turned,
    );
  }

  /// The same tile when it has to show [figure] from [now] on, which becomes
  /// the new 0. One that stands still starts after [wait]; a flap that is
  /// falling falls on.
  _Flips goingTo(
    _Figure figure, {
    required Duration now,
    required Duration flip,
    required Duration wait,
    required bool isDirect,
  }) {
    final (:index, :turned) = _flapAt(now);
    final isFalling = turned > 0;
    final shown = path[index];
    if (!isFalling && shown.text == figure.text) return _Flips.still(figure);
    final start = isFalling ? path[index + 1] : shown;
    final next = _Flips._(
      path: [
        if (isFalling) shown,
        if (start.text != figure.text) ...[
          start,
          if (!isDirect) ..._before(figure, after: start),
        ],
        // Also when it falls already: it may have been on its way past.
        figure,
      ],
      begin: Duration.zero,
      flip: flip,
    );
    return _Flips._(
      path: next.path,
      begin: isFalling ? next._timeOf(0) * -turned : wait,
      flip: flip,
    );
  }

  /// The figures right before [figure] in counting order, as they come past on
  /// a real board. None for a figure that is no digit from 0 to 9.
  static Iterable<_Figure> _before(_Figure figure, {required _Figure after}) =>
      switch (int.tryParse(figure.text)) {
        null => const [],
        final digit => [
          for (var back = _between; back > 0; back--)
            (text: '${(digit - back) % 10}', isPadding: figure.isPadding),
        ].skipWhile((passed) => passed.text == after.text),
      };
}

/// One figure on a tile with a split across its middle.
class _Tile extends StatelessWidget {
  const new({
    required this.from,
    required this.to,
    required this.progress,
    required this.reduceMotion,
    required this.style,
    required this.height,
    required this.width,
  });

  final _Figure from;
  final _Figure to;

  /// How far the flap has turned from [from] to [to], from 0 to 1. At 0 it
  /// stands still.
  final double progress;
  final bool reduceMotion;
  final TextStyle style;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final radius = Radius.circular(context.radii.sm);
    final split = context.strokes.divider * 2;
    Widget face(_Figure figure) => SizedBox(
      width: width,
      height: height,
      child: Center(
        child: Text(
          figure.text,
          style: figure.isPadding
              ? style.copyWith(color: scheme.onSurfaceVariant)
              : style,
          textScaler: TextScaler.noScaling,
        ),
      ),
    );
    Widget half(_Figure figure, {required bool top}) => ClipRect(
      child: Align(
        alignment: top ? Alignment.topCenter : Alignment.bottomCenter,
        heightFactor: 0.5,
        child: face(figure),
      ),
    );
    final Widget figures;
    if (progress == 0) {
      figures = face(from);
    } else if (reduceMotion) {
      figures = Stack(
        children: [
          Opacity(opacity: 1 - progress, child: face(from)),
          Opacity(opacity: progress, child: face(to)),
        ],
      );
    } else {
      // The top half falls towards you and down, showing the new top
      // behind it; then the new bottom half lands over the old one.
      final isFalling = progress < 0.5;
      figures = Stack(
        children: [
          Positioned(top: 0, left: 0, right: 0, child: half(to, top: true)),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: half(from, top: false),
          ),
          if (isFalling)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: _Flap(
                angle: progress * math.pi,
                alignment: Alignment.bottomCenter,
                color: Color.lerp(
                  scheme.surfaceContainerHigh,
                  scheme.surfaceContainerHighest,
                  progress * 2,
                ),
                radius: radius,
                isTop: true,
                child: half(from, top: true),
              ),
            )
          else
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _Flap(
                angle: -(1 - progress) * math.pi,
                alignment: Alignment.topCenter,
                color: Color.lerp(
                  scheme.surfaceContainerHighest,
                  scheme.surfaceContainerHigh,
                  (progress - 0.5) * 2,
                ),
                radius: radius,
                isTop: false,
                child: half(to, top: false),
              ),
            ),
        ],
      );
    }
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: scheme.surfaceContainerHigh,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(radius),
        ),
      ),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          children: [
            Positioned.fill(child: figures),
            // The split between the two halves.
            Positioned(
              left: 0,
              right: 0,
              top: (height - split) / 2,
              height: split,
              child: const ColoredBox(color: MapColors.space),
            ),
          ],
        ),
      ),
    );
  }
}

/// Half a tile turned [angle] radians about its edge on the split.
class _Flap extends StatelessWidget {
  const new({
    required this.angle,
    required this.alignment,
    required this.color,
    required this.radius,
    required this.isTop,
    required this.child,
  });

  final double angle;
  final Alignment alignment;
  final Color? color;
  final Radius radius;
  final bool isTop;
  final Widget child;

  @override
  Widget build(BuildContext context) => Transform(
    alignment: alignment,
    transform: Matrix4.identity()
      // A little depth, as a card turning towards you has.
      ..setEntry(3, 2, 0.0022)
      ..rotateX(angle),
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: isTop
            ? BorderRadius.vertical(top: radius)
            : BorderRadius.vertical(bottom: radius),
      ),
      child: child,
    ),
  );
}
