import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder_note.dart';
import 'package:visa_world_map/features/reminders/domain/failures/reminders_failure.dart';

/// Hands reminders to the system, which shows them also when the app is
/// closed.
abstract interface class IReminderScheduler {
  /// Asks the user whether the app may send notifications, unless they have
  /// answered before.
  @useResult
  Future<Either<RemindersFailure, Unit>> askPermission();

  /// Makes [notes] the only reminders to come. An empty list turns them off.
  @useResult
  Future<Either<RemindersFailure, Unit>> replaceAll(List<ReminderNote> notes);
}
