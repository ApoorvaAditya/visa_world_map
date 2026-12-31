import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder_note.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// How a reminder reads.
extension ReminderPresentation on Reminder {
  /// Its words.
  ReminderNote note(AppLocalizations l10n, PlaceNames names) => switch (this) {
    DocumentEndsReminder(:final document, :final lastDay, :final lead) =>
      ReminderNote(
        day: day,
        title: l10n.reminderEndsTitle(document.inSentence(l10n, names)),
        body: switch (lead) {
          ReminderLead.sixMonths => l10n.reminderEndsSixMonths,
          ReminderLead.oneMonth => l10n.reminderEndsOneMonth,
          ReminderLead.oneWeek => l10n.reminderEndsOneWeek,
        }(lastDay.label(l10n)),
      ),
    AccessChangesReminder(:final change, :final harder) => ReminderNote(
      day: day,
      title: l10n.reminderHarderTitle(harder),
      body: l10n.reminderHarderBody(
        change.date.label(l10n),
        change.causes.first.label(l10n, names, isPast: false),
      ),
    ),
  };
}
