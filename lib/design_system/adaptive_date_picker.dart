import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoDatePicker, CupertinoDatePickerMode;
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/show_drawer.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Lets the user pick a day from [firstDate] to [lastDate]: Apple's wheels on
/// a drawer called [title], or Material's date picker. `null` when they close
/// it without picking.
Future<DateTime?> pickDate(
  BuildContext context, {
  required String title,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) => switch (UiStyle.of(context)) {
  UiStyle.apple || UiStyle.appleDrawn => showDrawer(
    context,
    child: _WheelsPage(
      title: title,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  ),
  UiStyle.material => showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
  ),
};

/// The wheels are drawn by Flutter, also on iOS. UIKit's own calendar
/// (`CNDatePicker` in its inline style) lays itself out without end while the
/// drawer slides away, and the app hangs: every time on iOS 26.
class _WheelsPage extends HookWidget {
  const new({
    required this.title,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  /// As high as Apple's.
  static const double _height = 216;

  final String title;
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  Widget build(BuildContext context) {
    final value = useRef(initialDate);
    return FitsDrawer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DrawerTitleBar(title: title),
          // Lower on a phone on its side, so that the button stays in sight.
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _height),
              child: ScrollConfiguration(
                // A mouse turns the wheels too.
                behavior: ScrollConfiguration.of(context)
                    .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
                child: KeepsDrags(
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: initialDate,
                    minimumDate: firstDate,
                    maximumDate: lastDate,
                    minimumYear: firstDate.year,
                    maximumYear: lastDate.year,
                    onDateTimeChanged: (day) => value.value = day,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            minimum: EdgeInsets.all(context.spacing.md),
            child: AdaptiveButton(
              label: context.l10n.doneButton,
              onPressed: () => Navigator.pop(context, value.value),
            ),
          ),
        ],
      ),
    );
  }
}
