import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonConfig, CNButtonStyle, CNSymbol;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/ui_style.dart';

/// Visual weight of a button.
enum ButtonEmphasis {
  /// Toolbar / app bar actions.
  subtle,

  /// Secondary action.
  standard,

  /// The primary action of its area.
  prominent,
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
    UiStyle.apple => CNButton.icon(
      icon: CNSymbol(icon.sfSymbol),
      semanticLabel: label,
      enabled: onPressed != null,
      onPressed: onPressed,
      config: CNButtonConfig(style: _appleStyle),
    ),
    UiStyle.material => switch (emphasis) {
      ButtonEmphasis.subtle => IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.material),
      ),
      ButtonEmphasis.standard => IconButton.filledTonal(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.material),
      ),
      ButtonEmphasis.prominent => IconButton.filled(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.material),
      ),
    },
  };

  CNButtonStyle get _appleStyle => _glassStyle(emphasis);
}

CNButtonStyle _glassStyle(ButtonEmphasis emphasis) => switch (emphasis) {
  ButtonEmphasis.subtle || ButtonEmphasis.standard => CNButtonStyle.glass,
  ButtonEmphasis.prominent => CNButtonStyle.prominentGlass,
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
    UiStyle.apple => CNButton(
      label: label,
      semanticLabel: label,
      enabled: onPressed != null,
      onPressed: onPressed,
      config: CNButtonConfig(style: _glassStyle(emphasis)),
    ),
    UiStyle.material => switch (emphasis) {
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
    },
  };
}
