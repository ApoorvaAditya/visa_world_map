import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSwitch;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ui_style.dart';

/// On or off: Apple's look on Apple platforms and the web, a Material
/// `Switch` elsewhere. Drawn by Flutter everywhere, as it sits in rows that
/// scroll.
class AdaptiveSwitch extends StatelessWidget {
  /// Creates the switch.
  const new({required this.value, required this.onChanged, super.key});

  /// Whether it is on.
  final bool value;

  /// Called with what it was switched to.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple ||
    UiStyle.appleDrawn => CupertinoSwitch(value: value, onChanged: onChanged),
    UiStyle.material => Switch(value: value, onChanged: onChanged),
  };
}
