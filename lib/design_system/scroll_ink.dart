import 'package:material_ui/material_ui.dart';

/// Keeps the highlights of pressed rows inside the list they scroll in.
///
/// Material paints them on the nearest `Material`, by default the whole
/// drawer, so a row that has half scrolled away also lit up behind the title.
class ScrollInk extends StatelessWidget {
  /// Wraps the scroll view [child].
  const new({required this.child, super.key});

  /// The scroll view.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Material(type: MaterialType.transparency, child: child);
}
