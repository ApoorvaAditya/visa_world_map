import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Text that goes on to the next line only between words.
///
/// Flutter breaks a word that is wider than its line in two. Here the text
/// gets smaller instead, just enough for the longest word.
class WholeWords extends StatelessWidget {
  /// Creates the text.
  const new(this.text, {this.style, this.semanticsLabel, super.key});

  /// What it says.
  final String text;

  /// How it looks, if not like the text around it.
  final TextStyle? style;

  /// What a screen reader says, if not [text].
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: max(constraints.maxWidth, _longestWord(context)),
        ),
        child: Text(text, style: style, semanticsLabel: semanticsLabel),
      ),
    ),
  );

  double _longestWord(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    // Rounded up, or the last letter may not fit after all.
    final width = painter.minIntrinsicWidth.ceilToDouble();
    painter.dispose();
    return width;
  }
}
