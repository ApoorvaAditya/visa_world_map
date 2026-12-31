import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';

part 'reminder.freezed.dart';

/// How long before something happens a reminder comes.
enum ReminderLead {
  /// Many countries want a passport to be valid for that long.
  sixMonths,

  /// Time to renew it.
  oneMonth,

  /// The last call.
  oneWeek;

  /// The day of a reminder for something that happens on [date].
  CalendarDate before(CalendarDate date) => switch (this) {
    sixMonths => date.addMonths(-6),
    oneMonth => date.addMonths(-1),
    oneWeek => date.addDays(-7),
  };
}

/// Something worth knowing before it happens.
@freezed
sealed class Reminder with _$Reminder {
  const new _();

  /// [document] is valid until [lastDay].
  const factory documentEnds({
    required TravelDocument document,
    required CalendarDate lastDay,
    required ReminderLead lead,
  }) = DocumentEndsReminder;

  /// On the day of [change], [harder] places ask for more than before,
  /// although no document ends. Comes a week before.
  const factory accessChanges({
    required AccessChanged change,
    required int harder,
  }) = AccessChangesReminder;

  /// The day it comes.
  CalendarDate get day => switch (this) {
    DocumentEndsReminder(:final lastDay, :final lead) => lead.before(lastDay),
    AccessChangesReminder(:final change) => ReminderLead.oneWeek.before(
      change.date,
    ),
  };
}
