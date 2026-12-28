// cupertino_native_better and liquid_glass_widgets still use the Cupertino
// library inside Flutter, so `_LegacyCupertino` has to speak to that one.
// ignore_for_file: deprecated_member_use
import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNDatePicker, CNDatePickerStyle;
import 'package:flutter/cupertino.dart' show CupertinoTheme, CupertinoThemeData;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalCupertinoLocalizations;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/design_system/show_drawer.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Lets the user pick a day from [firstDate] to [lastDate]: Apple's calendar
/// on a drawer called [title], or Material's date picker. `null` when they
/// close it without picking.
Future<DateTime?> pickDate(
  BuildContext context, {
  required String title,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) {
  Future<DateTime?> onDrawer(_CalendarBuilder calendar) => showDrawer(
    context,
    child: _CalendarPage(
      title: title,
      initialDate: initialDate,
      calendar: calendar,
    ),
  );
  return switch (UiStyle.of(context)) {
    UiStyle.apple => onDrawer(
      (context, value, onChanged) => CNDatePicker(
        value: value,
        onChanged: onChanged,
        style: CNDatePickerStyle.inline,
        minimumDate: firstDate,
        maximumDate: lastDate,
        tint: _tint(context),
        locale: Localizations.localeOf(context),
        semanticLabel: title,
      ),
    ),
    UiStyle.appleDrawn => onDrawer((context, value, onChanged) {
      final locale = Localizations.localeOf(context).toLanguageTag();
      final startsOnSunday =
          MaterialLocalizations.of(context).firstDayOfWeekIndex == 0;
      return DrawnCalendar(
        value: value,
        onChanged: onChanged,
        firstDate: firstDate,
        lastDate: lastDate,
        tint: _tint(context),
        startsOnSunday: startsOnSunday,
        monthNames: [
          for (var month = 1; month <= 12; month++)
            DateFormat('LLLL', locale).format(DateTime(2023, month)),
        ],
        weekdayNames: [
          // The first of January 2023 was a Sunday.
          for (var day = startsOnSunday ? 1 : 2, i = 0; i < 7; i++)
            DateFormat.E(locale).format(DateTime(2023, 1, day + i)),
        ],
      );
    }),
    UiStyle.material => showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  };
}

typedef _CalendarBuilder = Widget Function(
  BuildContext context,
  DateTime value,
  ValueChanged<DateTime> onChanged,
);

/// A grey between the text and the page. Both calendars write in white on it
/// and use it for text on the page, so it has to stand out from both.
Color _tint(BuildContext context) => Color.alphaBlend(
  context.colorScheme.onSurface.withValues(alpha: 0.55),
  context.colorScheme.surface,
);

class _CalendarPage extends HookWidget {
  const new({
    required this.title,
    required this.initialDate,
    required this.calendar,
  });

  final String title;
  final DateTime initialDate;
  final _CalendarBuilder calendar;

  @override
  Widget build(BuildContext context) {
    final value = useState(initialDate);
    return GroupedPage(
      title: title,
      children: [
        _LegacyCupertino(
          child: Builder(
            builder: (context) =>
                calendar(context, value.value, (day) => value.value = day),
          ),
        ),
        SizedBox(height: context.spacing.lg),
        AdaptiveButton(
          label: context.l10n.doneButton,
          onPressed: () => Navigator.pop(context, value.value),
        ),
      ],
    );
  }
}

/// Gives [child] the texts and the brightness of the app in the form that
/// packages expect which still use the Cupertino library inside Flutter.
///
/// Without the texts, the wheels that iOS shows before version 26 fail. Without
/// the brightness, calendars follow the device and not the app.
class _LegacyCupertino extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Localizations.override(
    context: context,
    delegates: const [GlobalCupertinoLocalizations.delegate],
    child: CupertinoTheme(
      data: CupertinoThemeData(brightness: context.theme.brightness),
      child: child,
    ),
  );
}
