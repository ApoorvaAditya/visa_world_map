import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A number on split-flap tiles, like a departures board. When it changes,
/// each digit that changes flips once, straight to its new value, the last
/// one first. Digits that stay the same stay still. With reduced motion, the
/// changed digits fade instead.
///
/// It says nothing to screen readers: whatever shows it says the number in
/// words.
class FlapNumber extends HookWidget {
  /// Shows [text], such as "157", in [style] on tiles.
  const new(this.text, {required this.style, super.key});

  /// At most how many tiles wait for the one after them, so that a long
  /// number still turns in time.
  static const int _steps = 2;

  /// Its figures, as the language writes them.
  final String text;

  /// How the figures look. Its size sets the size of the tiles.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final motion = context.motion;
    final controller = useAnimationController(
      duration: motion.flip + motion.flipStagger * _steps,
      initialValue: 1,
    );
    final shown = useRef(text);
    final from = useRef(text);
    useEffect(() {
      if (shown.value == text) return null;
      from.value = shown.value;
      shown.value = text;
      controller
          .forward(from: 0)
          .then((_) => HapticFeedback.lightImpact().ignore())
          .ignore();
      return null;
    }, [text]);
    final progress = useAnimation(controller);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    // Large as it is. More would push the tabs out of sight.
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    final fontSize = scaler.scale(style?.fontSize ?? 36);
    final figures = (style ?? const TextStyle()).copyWith(
      fontSize: fontSize * 1.04,
      fontWeight: FontWeight.w800,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final isMoving = progress < 1;
    final now = text.characters.toList();
    final was = isMoving ? from.value.characters.toList() : now;
    final count = math.max(now.length, was.length);
    // A tile that was not there flips in from blank, and one that goes
    // flips out to blank.
    List<String> padded(List<String> figures) => [
      for (var i = figures.length; i < count; i++) ' ',
      ...figures,
    ];
    final after = padded(now);
    final before = padded(was);
    return ExcludeSemantics(
      // Figures read left to right in every language.
      child: Directionality(
        textDirection: TextDirection.ltr,
        // Wraps rather than overflows where a long number meets large text.
        child: Wrap(
          spacing: fontSize * 0.1,
          runSpacing: fontSize * 0.1,
          children: [
            for (var i = 0; i < count; i++)
              _Tile(
                from: before[i],
                to: after[i],
                progress: _progressOf(motion, progress, count - 1 - i),
                reduceMotion: reduceMotion,
                style: figures,
                height: fontSize * 1.36,
                width: fontSize * 0.8,
              ),
          ],
        ),
      ),
    );
  }

  /// How far the digit [fromEnd] places from the last one has flipped, from
  /// 0 to 1, when the whole change is [progress] along.
  static double _progressOf(AppMotion motion, double progress, int fromEnd) {
    final stagger = motion.flipStagger.inMicroseconds;
    final total = motion.flip.inMicroseconds + stagger * _steps;
    final delay = stagger * math.min(fromEnd, _steps) / total;
    final length = motion.flip.inMicroseconds / total;
    return ((progress - delay) / length).clamp(0, 1);
  }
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

  /// The figure before the change, or a space for a tile that was not there.
  final String from;
  final String to;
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
    // A separator, such as a comma, stands between the tiles on none.
    if (!_isFigure(from) && !_isFigure(to)) {
      return SizedBox(
        height: height,
        child: Center(
          widthFactor: 1,
          child: Text(to, style: style, textScaler: TextScaler.noScaling),
        ),
      );
    }
    final isFlipping = from != to && progress < 1;
    Widget face(String figure) => SizedBox(
      width: width,
      height: height,
      child: Center(
        child: Text(figure, style: style, textScaler: TextScaler.noScaling),
      ),
    );
    Widget half(String figure, {required bool top}) => ClipRect(
      child: Align(
        alignment: top ? Alignment.topCenter : Alignment.bottomCenter,
        heightFactor: 0.5,
        child: face(figure),
      ),
    );
    final Widget figures;
    if (!isFlipping) {
      figures = face(to);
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

/// A digit, in any script.
final _figure = RegExp(r'^\p{Nd}$', unicode: true);

bool _isFigure(String character) => _figure.hasMatch(character);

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
