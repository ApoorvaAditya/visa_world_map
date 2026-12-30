import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonConfig, CNSymbol;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/design_system/unclipped.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Visual weight of a button.
enum ButtonEmphasis {
  /// Toolbar / app bar actions.
  subtle,

  /// Secondary action.
  standard,

  /// The primary action of its area.
  prominent,

  /// Deletes something, so it is red.
  destructive,
}

/// Icon-only button: Liquid Glass on Apple platforms, a Material icon button
/// elsewhere.
///
/// [label] is required: it is the tooltip on Material and the accessibility
/// label everywhere, so an unlabeled icon button cannot be built. A `null`
/// [onPressed] disables the button (it stays visible and is announced as
/// disabled).
class AdaptiveIconButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.emphasis = ButtonEmphasis.standard,
    super.key,
  });

  /// The icon, in both vocabularies.
  final AppIcon icon;

  /// Localized tooltip / accessibility label.
  final String label;

  /// Called on tap; `null` disables the button.
  final VoidCallback? onPressed;

  /// Visual weight.
  final ButtonEmphasis emphasis;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => Unclipped(
      child: CNButton.icon(
        autoHideOnModal: false,
        // not-a-token: the symbol size of iOS's own bar buttons
        icon: CNSymbol(icon.sfSymbol, size: 17),
        semanticLabel: label,
        enabled: onPressed != null,
        onPressed: onPressed,
        config: _appleConfig(context, emphasis),
      ),
    ),
    UiStyle.appleDrawn || UiStyle.material => switch (emphasis) {
      ButtonEmphasis.subtle => IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.of(context)),
      ),
      ButtonEmphasis.standard => IconButton.filledTonal(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.of(context)),
      ),
      ButtonEmphasis.prominent => IconButton.filled(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.of(context)),
      ),
      ButtonEmphasis.destructive => IconButton.filledTonal(
        tooltip: label,
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: context.colorScheme.surfaceContainerHigh,
          foregroundColor: context.colorScheme.error,
        ),
        icon: Icon(icon.of(context)),
      ),
    },
  };
}

CNButtonConfig _appleConfig(BuildContext context, ButtonEmphasis emphasis) =>
    switch (emphasis) {
      ButtonEmphasis.subtle ||
      ButtonEmphasis.standard => const CNButtonConfig(),
      ButtonEmphasis.prominent => CNButtonConfig(
        style: .prominentGlass,
        labelColor: context.colorScheme.onPrimary,
      ),
      ButtonEmphasis.destructive => CNButtonConfig(
        labelColor: context.colorScheme.error,
      ),
    };

/// Text button: Liquid Glass on Apple platforms, a Material button elsewhere.
class AdaptiveButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.label,
    required this.onPressed,
    this.emphasis = ButtonEmphasis.prominent,
    super.key,
  });

  /// Localized button text (also the accessibility label).
  final String label;

  /// Called on tap; `null` disables the button.
  final VoidCallback? onPressed;

  /// Visual weight.
  final ButtonEmphasis emphasis;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => Unclipped(
      child: CNButton(
        autoHideOnModal: false,
        label: label,
        semanticLabel: label,
        enabled: onPressed != null,
        onPressed: onPressed,
        tint: emphasis == ButtonEmphasis.prominent
            ? context.colorScheme.primary
            : null,
        config: _appleConfig(context, emphasis),
      ),
    ),
    UiStyle.appleDrawn || UiStyle.material => switch (emphasis) {
      ButtonEmphasis.subtle => TextButton(
        onPressed: onPressed,
        child: Text(label),
      ),
      ButtonEmphasis.standard => FilledButton.tonal(
        onPressed: onPressed,
        child: Text(label),
      ),
      ButtonEmphasis.prominent => FilledButton(
        onPressed: onPressed,
        child: Text(label),
      ),
      ButtonEmphasis.destructive => FilledButton.tonal(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: context.colorScheme.surfaceContainerHigh,
          foregroundColor: context.colorScheme.error,
        ),
        child: Text(label),
      ),
    },
  };
}
