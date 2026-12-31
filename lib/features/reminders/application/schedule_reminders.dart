import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder_note.dart';
import 'package:visa_world_map/features/reminders/domain/failures/reminders_failure.dart';
import 'package:visa_world_map/features/reminders/domain/repositories/i_reminder_scheduler.dart';

/// Makes these the only reminders to come.
@injectable
class ScheduleReminders
    implements UseCase<RemindersFailure, Unit, List<ReminderNote>> {
  /// Creates the use case on top of [_scheduler].
  const new(this._scheduler);

  final IReminderScheduler _scheduler;

  @override
  Future<Either<RemindersFailure, Unit>> call(List<ReminderNote> params) =>
      _scheduler.replaceAll(params);
}
