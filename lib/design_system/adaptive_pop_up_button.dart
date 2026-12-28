import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNPopUpButton, CNPopUpButtonItem;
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
/// pop-up button on Apple platforms, a drawn one on web, a Material menu
/// elsewhere.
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

  /// Height of what can be touched.
  static const double _height = 48;

  @override
  Widget build(BuildContext context) {
    final color = context.colorScheme.onSurfaceVariant;
    return switch (UiStyle.of(context)) {
      UiStyle.apple => CNPopUpButton<T>(
        autoHideOnModal: false,
        tint: color,
        semanticLabel: semanticLabel,
        value: selected,
        items: [
          for (final (:value, :label, locale: _) in options)
            CNPopUpButtonItem(value: value, label: label),
        ],
        onChanged: onChanged,
      ),
      UiStyle.appleDrawn => CupertinoMenuAnchor(
        menuChildren: [
          for (final (:value, :label, :locale) in options)
            Semantics(
              selected: value == selected,
              child: CupertinoMenuItem(
                leading: value == selected
                    ? Icon(AppIcons.check.of(context), size: 18)
                    : null,
                onPressed: () => onChanged(value),
                child: Text(label, locale: locale),
              ),
            ),
        ],
        builder: (context, controller, _) => CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: const Size.square(_height),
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
                    ? Icon(AppIcons.check.of(context), size: 20)
                    : null,
                onPressed: () => onChanged(value),
                child: Text(label, locale: locale),
              ),
            ),
        ],
        builder: (context, controller, _) => TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size.square(_height),
            foregroundColor: color,
          ),
          onPressed: () => _toggle(controller),
          child: _chosen(context, color),
        ),
      ),
    };
  }

  Widget _chosen(BuildContext context, Color color) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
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
      Icon(AppIcons.choose.of(context), size: 18, color: color),
    ],
  );

  static void _toggle(MenuController controller) =>
      controller.isOpen ? controller.close() : controller.open();
}
