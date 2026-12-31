import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_failure.freezed.dart';

/// Every way a settings operation can fail.
@freezed
sealed class SettingsFailure with _$SettingsFailure {
  /// Local storage could not be read or written.
  const factory storage() = SettingsStorageFailure;

  /// Stored settings exist but are not valid.
  const factory corruptedData() = SettingsCorruptedDataFailure;

  /// The app may not send notifications, so reminders stay off.
  const factory noNotifications() = SettingsNoNotificationsFailure;

  /// The system did not take the reminders back, so they stay on.
  const factory remindersNotStopped() = SettingsRemindersNotStoppedFailure;
}
