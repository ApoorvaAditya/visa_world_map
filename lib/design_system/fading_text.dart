import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A line that fades into its next words.
///
/// Words that change faster than they fade never pile up: the fade that runs
/// ends first, and the next one goes straight to the latest words. For words
/// that something around it says to screen readers.
class FadingText extends HookWidget {
  /// Shows [text] in [style].
  const new(this.text, {this.style, super.key});

  /// The words.
  final String text;

  /// How they look.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final controller = useAnimationController(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : context.mapTokens.fade,
      initialValue: 1,
    );
    final latest = useRef(text);
    final from = useRef(text);
    final to = useRef(text);
    latest.value = text;
    void fade() {
      if (to.value == latest.value) return;
      from.value = to.value;
      to.value = latest.value;
      controller.forward(from: 0).then((_) => fade()).ignore();
    }

    useEffect(() {
      if (!controller.isAnimating) fade();
      return null;
    }, [text]);
    final progress = useAnimation(controller);
    final next = Text(to.value, style: style);
    if (progress == 1) return next;
    return Stack(
      alignment: AlignmentDirectional.centerStart,
      children: [
        Opacity(
          opacity: 1 - progress,
          child: Text(from.value, style: style),
        ),
        Opacity(opacity: progress, child: next),
      ],
    );
  }
}
