import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminders_failure.freezed.dart';

/// Why reminders did not work.
@freezed
sealed class RemindersFailure with _$RemindersFailure {
  /// The user does not let the app send notifications.
  const factory denied() = RemindersDenied;

  /// The system did not take them.
  const factory unavailable() = RemindersUnavailable;
}
