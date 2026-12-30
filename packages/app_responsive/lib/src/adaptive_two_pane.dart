import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:app_responsive/src/window_class.dart';
import 'package:app_theme/app_theme.dart';
import 'package:flutter/widgets.dart';

/// Two panes side by side when there is room, one when there is not, and
/// split along the hinge or fold of a foldable so nothing is hidden in the
/// crease.
///
/// [single] is **required**: it is what narrow windows show (typically the
/// list, with the detail opened as its own screen), so a narrow window always
/// has an answer.
///
/// - A vertical hinge, or a half-opened vertical fold, puts [first] left and
///   [second] right of it (mirrored by text direction is the app's call).
///   Each side must be at least `context.layout.minPaneWidth` wide,
///   otherwise the width rule below applies.
/// - Otherwise, from a medium window up ([WindowWidthClass]), [first] takes
///   [splitFraction] of the width and [second] the rest.
///
/// Place it where it fills the window's width (the body of a screen):
/// display features are reported in screen coordinates.
class AdaptiveTwoPane extends StatelessWidget {
  /// Creates the two-pane.
  const new({
    required this.first,
    required this.second,
    required this.single,
    this.splitFraction = 0.4,
    super.key,
  }) : assert(
         splitFraction > 0.1 && splitFraction < 0.9,
         'splitFraction must leave room for both panes',
       );

  /// The primary pane (a list, a menu).
  final Widget first;

  /// The secondary pane (the detail).
  final Widget second;

  /// What to show when only one pane fits.
  final Widget single;

  /// The share of the width [first] takes without a hinge.
  final double splitFraction;

  /// A hinge, or a half-opened fold, that runs top to bottom.
  static DisplayFeature? _separator(List<DisplayFeature> features) {
    for (final feature in features) {
      final separates =
          feature.type == DisplayFeatureType.hinge ||
          (feature.type == DisplayFeatureType.fold &&
              feature.state == DisplayFeatureState.postureHalfOpened);
      if (separates && feature.bounds.height > feature.bounds.width) {
        return feature;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final separator = _separator(MediaQuery.displayFeaturesOf(context));
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final minPaneWidth = context.layout.minPaneWidth;
        if (separator != null) {
          final left = separator.bounds.left;
          final right = width - separator.bounds.right;
          if (left >= minPaneWidth && right >= minPaneWidth) {
            return Row(
              children: [
                SizedBox(width: left, child: first),
                SizedBox(width: separator.bounds.width),
                Expanded(child: second),
              ],
            );
          }
        }
        if (WindowWidthClass.of(width) != WindowWidthClass.compact) {
          return Row(
            children: [
              SizedBox(width: width * splitFraction, child: first),
              Expanded(child: second),
            ],
          );
        }
        return single;
      },
    );
  }
}
