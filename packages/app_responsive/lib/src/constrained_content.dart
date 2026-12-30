import 'package:app_theme/app_theme.dart';
import 'package:flutter/widgets.dart';

/// Keeps content to a readable width and centres it, so lists and forms do
/// not stretch edge to edge on tablets and desktop windows. On narrow
/// windows it changes nothing.
///
/// A given [maxWidth] is at least 320 and finite, so the column can neither
/// collapse nor be disabled by accident.
class ConstrainedContent extends StatelessWidget {
  /// Creates the column; `context.layout.readableWidth` wide at most unless
  /// [maxWidth] says otherwise.
  const new({required this.child, this.maxWidth, super.key})
    : assert(
        maxWidth == null || maxWidth >= 320 && maxWidth < double.infinity,
        'maxWidth must be finite and at least 320',
      );

  /// The widest the content may be; the theme's readable width when `null`.
  final double? maxWidth;

  /// The content.
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? context.layout.readableWidth,
      ),
      child: child,
    ),
  );
}
