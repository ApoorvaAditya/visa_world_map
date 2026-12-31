import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';

part 'reminder_note.freezed.dart';

/// A reminder in the words of the user's language.
@freezed
abstract class ReminderNote with _$ReminderNote {
  /// Creates a note that comes on [day].
  const factory({
    required CalendarDate day,
    required String title,
    required String body,
  }) = _ReminderNote;
}
