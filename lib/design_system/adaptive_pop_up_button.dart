import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoButton, CupertinoMenuAnchor, CupertinoMenuItem;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Something to choose: its name, and the language of the name when that is
/// not the one of the app, so that screen readers pronounce it correctly.
typedef PopUpOption<T> = ({T value, String label, Locale? locale});

/// Shows what is chosen, and opens a menu to choose something else: Apple's
/// pop-up button on Apple platforms and web, a Material menu elsewhere.
///
/// Apple's is drawn by Flutter, also on iOS. The menu of UIKit's own button
/// (`CNPopUpButton`) stays open when the page around it is tapped, and even
/// over the next page: every time on iOS 26.
///
/// For more choices than fit next to each other; for a few, use an
/// `AdaptiveSegmentedControl`.
class AdaptivePopUpButton<T> extends StatelessWidget {
  /// Creates the button. [selected] must be the value of one of [options].
  new({
    required this.options,
    required this.selected,
    required this.semanticLabel,
    required this.onChanged,
    super.key,
  }) : assert(
         options.any((option) => option.value == selected),
         'selected must be in options',
       );

  /// What there is, in the order of the menu.
  final List<PopUpOption<T>> options;

  /// The value that is chosen.
  final T selected;

  /// Says what the choice is about. Screen readers add what is chosen.
  final String semanticLabel;

  /// Called with the new value.
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.colorScheme.onSurfaceVariant;
    return switch (UiStyle.of(context)) {
      UiStyle.apple || UiStyle.appleDrawn => CupertinoMenuAnchor(
        menuChildren: [
          for (final (:value, :label, :locale) in options)
            Semantics(
              selected: value == selected,
              child: CupertinoMenuItem(
                decoration: _surface(context),
                // The others stay in line with the one that is chosen.
                leading: Opacity(
                  opacity: value == selected ? 1 : 0,
                  child: Icon(
                    AppIcons.check.of(context),
                    size: context.sizes.iconSm,
                  ),
                ),
                onPressed: () => onChanged(value),
                child: Text(label, locale: locale),
              ),
            ),
        ],
        builder: (context, controller, _) => CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.square(context.sizes.control),
          onPressed: () => _toggle(controller),
          child: _chosen(context, color),
        ),
      ),
      UiStyle.material => MenuAnchor(
        menuChildren: [
          for (final (:value, :label, :locale) in options)
            Semantics(
              selected: value == selected,
              child: MenuItemButton(
                trailingIcon: value == selected
                    ? Icon(
                        AppIcons.check.of(context),
                        size: context.sizes.iconMd,
                      )
                    : null,
                onPressed: () => onChanged(value),
                child: Text(label, locale: locale),
              ),
            ),
        ],
        builder: (context, controller, _) => TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.square(context.sizes.control),
            foregroundColor: color,
          ),
          onPressed: () => _toggle(controller),
          child: _chosen(context, color),
        ),
      ),
    };
  }

  /// Hides the page behind the menu, whose own surface lets it shine through
  /// the names.
  WidgetStateProperty<BoxDecoration> _surface(BuildContext context) {
    final scheme = context.colorScheme;
    return WidgetStateProperty.resolveWith(
      (states) => BoxDecoration(
        backgroundBlendMode: BlendMode.srcOver,
        color: Color.alphaBlend(
          scheme.onSurface.withValues(
            alpha: states.isEmpty ? 0 : context.opacities.hover,
          ),
          scheme.surfaceContainerHighest,
        ),
      ),
    );
  }

  Widget _chosen(BuildContext context, Color color) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: context.spacing.xs,
    children: [
      for (final (:value, :label, :locale) in options)
        if (value == selected)
          Flexible(
            child: Text(
              label,
              // What the button is about, too.
              semanticsLabel: '$semanticLabel, $label',
              locale: locale,
              style: context.textTheme.bodyLarge?.copyWith(color: color),
            ),
          ),
      Icon(
        AppIcons.choose.of(context),
        size: context.sizes.iconSm,
        color: color,
      ),
    ],
  );

  static void _toggle(MenuController controller) =>
      controller.isOpen ? controller.close() : controller.open();
}
