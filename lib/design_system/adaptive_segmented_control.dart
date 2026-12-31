import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNSegmentedControl;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Single choice among the values of an enum: a native (Liquid Glass)
/// segmented control on Apple platforms, a Material `SegmentedButton`
/// elsewhere.
///
/// Typed over the enum itself, so labels and callbacks work with real values,
/// never indices. Pass `MyEnum.values` as [values]; [selected] must be one of
/// them (asserted), which `MyEnum.values` always guarantees.
class AdaptiveSegmentedControl<T extends Enum> extends StatelessWidget {
  /// Creates the control for every value in [values] (pass `MyEnum.values`).
  new({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.semanticLabel,
    required this.onChanged,
    super.key,
  }) : assert(values.contains(selected), 'selected must be in values');

  /// All values of the enum, in display order.
  final List<T> values;

  /// The selected value.
  final T selected;

  /// Localized segment label for a value.
  final String Function(T value) labelOf;

  /// Localized accessibility label for the whole control.
  final String semanticLabel;

  /// Called with the newly selected value.
  final ValueChanged<T> onChanged;

  /// Native controls are 32pt. The package's Cupertino fallback (iOS < 26)
  /// needs 48pt or it overflows at the default height.
  static double get _appleHeight => hasNativeControls ? 32 : 48;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => CNSegmentedControl(
      autoHideOnModal: false,
      labels: [for (final value in values) labelOf(value)],
      height: _appleHeight,
      selectedIndex: values.indexOf(selected),
      semanticLabel: semanticLabel,
      onValueChanged: (index) => onChanged(values[index]),
    ),
    UiStyle.appleDrawn => Semantics(
      label: semanticLabel,
      container: true,
      child: _DrawnSegments(
        labels: [for (final value in values) labelOf(value)],
        selected: values.indexOf(selected),
        onChanged: (index) => onChanged(values[index]),
      ),
    ),
    UiStyle.material => Semantics(
      label: semanticLabel,
      container: true,
      child: SegmentedButton<T>(
        segments: [
          for (final value in values)
            ButtonSegment(value: value, label: Text(labelOf(value))),
        ],
        selected: {selected},
        showSelectedIcon: false,
        onSelectionChanged: (selection) => onChanged(selection.single),
      ),
    ),
  };
}

/// Segments in Apple's style with a thumb that slides to the chosen one, as
/// round as the cards of a form. Flutter's own is always almost square.
class _DrawnSegments extends StatelessWidget {
  const new({
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final List<String> labels;

  /// Which of the [labels] is on.
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final gap = context.spacing.xs;
    ShapeDecoration round(Color color, double radius) => ShapeDecoration(
      color: color,
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );
    void choose(int index) {
      if (index != selected) onChanged(index);
    }

    return LayoutBuilder(
      builder: (context, constraints) => GestureDetector(
        // The thumb goes with a finger that slides along.
        onHorizontalDragUpdate: (details) {
          final along = (details.localPosition.dx / constraints.maxWidth).clamp(
            0.0,
            1.0,
          );
          final index = (along * labels.length).floor().clamp(
            0,
            labels.length - 1,
          );
          choose(
            Directionality.of(context) == TextDirection.rtl
                ? labels.length - 1 - index
                : index,
          );
        },
        child: DecoratedBox(
          decoration: round(scheme.surfaceContainerHigh, context.radii.card),
          child: Padding(
            padding: EdgeInsets.all(gap),
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedAlign(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : context.mapTokens.fade,
                    curve: Curves.easeOutCubic,
                    alignment: AlignmentDirectional(
                      labels.length < 2
                          ? 0
                          : selected / (labels.length - 1) * 2 - 1,
                      0,
                    ),
                    child: FractionallySizedBox(
                      widthFactor: 1 / labels.length,
                      heightFactor: 1,
                      child: DecoratedBox(
                        decoration: round(
                          scheme.surfaceContainerHighest,
                          context.radii.card - gap,
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (final (index, label) in labels.indexed)
                      Expanded(
                        child: Semantics(
                          container: true,
                          button: true,
                          inMutuallyExclusiveGroup: true,
                          selected: index == selected,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => choose(index),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: context.sizes.control - gap,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(gap),
                                child: Center(
                                  heightFactor: 1,
                                  child: Text(
                                    label,
                                    textAlign: TextAlign.center,
                                    style: context.textTheme.labelLarge
                                        ?.copyWith(color: scheme.onSurface),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
