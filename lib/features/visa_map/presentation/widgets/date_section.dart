import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_date_picker.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// A row that asks for a day.
class DateSection extends StatelessWidget {
  /// Creates the section.
  const new({
    required this.header,
    required this.addLabel,
    required this.date,
    required this.first,
    required this.last,
    required this.today,
    required this.onChanged,
    this.error,
    super.key,
  });

  /// What the day is.
  final String header;

  /// Stands in the row while there is no day.
  final String addLabel;

  /// What is wrong with it.
  final String? error;

  /// The day, once there is one.
  final Option<CalendarDate> date;

  /// The first day to choose from.
  final CalendarDate first;

  /// The last one.
  final CalendarDate last;

  /// Where the choice starts while there is no day.
  final CalendarDate today;

  /// Called with the day that was picked.
  final ValueChanged<CalendarDate> onChanged;

  @override
  Widget build(BuildContext context) => GroupedSection(
    header: header,
    error: error,
    children: [
      GroupedRow(
        leading: Icon(AppIcons.calendar.of(context)),
        title: Text(
          date.match(() => addLabel, (date) => date.label(context.l10n)),
        ),
        trailing: Icon(AppIcons.choose.of(context)),
        onTap: () async {
          final picked = await pickDate(
            context,
            title: header,
            initialDate: date.getOrElse(() => _between(today)).local,
            firstDate: first.local,
            lastDate: last.local,
          );
          if (picked != null && context.mounted) {
            onChanged(CalendarDate.of(picked));
          }
        },
      ),
    ],
  );

  CalendarDate _between(CalendarDate day) => switch (day) {
    _ when day.isAfter(last) => last,
    _ when day.isBefore(first) => first,
    _ => day,
  };
}
