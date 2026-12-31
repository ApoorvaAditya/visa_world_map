import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/reminders/domain/repositories/i_reminder_scheduler.dart';
import 'package:visa_world_map/features/settings/application/update_settings.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';

/// Saves a new [RemindersPreference] and returns the updated settings.
///
/// They stay off when the user does not let the app send notifications.
/// Turning them off takes back the ones to come.
@injectable
class UpdateRemindersPreference
    implements UseCase<SettingsFailure, AppSettings, RemindersPreference> {
  /// Creates the use case.
  const new(this._repository, this._scheduler);

  final ISettingsRepository _repository;
  final IReminderScheduler _scheduler;

  @override
  Future<Either<SettingsFailure, AppSettings>> call(
    RemindersPreference params,
  ) => switch (params) {
    RemindersPreference.on =>
      TaskEither(_scheduler.askPermission)
          .mapLeft((_) => const SettingsFailure.noNotifications())
          .flatMap((_) => _save(params))
          .run(),
    RemindersPreference.off =>
      TaskEither(() => _scheduler.replaceAll(const []))
          .mapLeft((_) => const SettingsFailure.remindersNotStopped())
          .flatMap((_) => _save(params))
          .run(),
  };

  TaskEither<SettingsFailure, AppSettings> _save(
    RemindersPreference reminders,
  ) => TaskEither(
    () => updateSettings(_repository, (s) => s.copyWith(reminders: reminders)),
  );
}
