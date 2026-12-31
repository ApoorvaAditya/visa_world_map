import 'package:app_core/app_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:visa_world_map/features/reminders/domain/entities/reminder_note.dart';
import 'package:visa_world_map/features/reminders/domain/failures/reminders_failure.dart';
import 'package:visa_world_map/features/reminders/domain/repositories/i_reminder_scheduler.dart';

/// [IReminderScheduler] on the notifications of the phone or Mac.
@LazySingleton(as: IReminderScheduler)
final class LocalReminderScheduler implements IReminderScheduler {
  /// Creates the scheduler on top of [_plugin].
  new(this._plugin, this._clock, this._logger);

  /// Production instance used by DI.
  @factoryMethod
  new create(Clock clock, AppLogger logger)
    : this(FlutterLocalNotificationsPlugin(), clock, logger);

  /// iOS keeps the first 64 of an app and drops the others.
  static const int most = 60;

  /// The hour of the day at which they come.
  static const int hour = 10;

  static const InitializationSettings _settings = InitializationSettings(
    android: AndroidInitializationSettings('ic_launcher_monochrome'),
    // Asked for when the user turns reminders on, not when the app starts.
    iOS: DarwinInitializationSettings(
      requestAlertPermission: false,
      requestSoundPermission: false,
      requestBadgePermission: false,
    ),
    macOS: DarwinInitializationSettings(
      requestAlertPermission: false,
      requestSoundPermission: false,
      requestBadgePermission: false,
    ),
  );

  final FlutterLocalNotificationsPlugin _plugin;
  final Clock _clock;
  final AppLogger _logger;

  /// The last call. The next one waits for it, or two would mix their lists.
  Future<void> _running = Future.value();

  @override
  Future<Either<RemindersFailure, Unit>> askPermission() => _run(() async {
    final isAllowed =
        await _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, sound: true) ??
        await _plugin
            .resolvePlatformSpecificImplementation<
              MacOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, sound: true) ??
        await _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >()
            ?.requestNotificationsPermission() ??
        false;
    return isAllowed ? right(unit) : left(const RemindersFailure.denied());
  });

  @override
  Future<Either<RemindersFailure, Unit>> replaceAll(List<ReminderNote> notes) =>
      _run(() async {
        await _plugin.cancelAllPendingNotifications();
        final now = _clock.now();
        final coming = [
          for (final note in notes)
            if (_momentOn(note.day.local) case final at when at.isAfter(now))
              (note: note, at: at),
        ].take(most);
        for (final (id, (:note, :at)) in coming.indexed) {
          await _plugin.zonedSchedule(
            id: id,
            title: note.title,
            body: note.body,
            // The same moment, whatever the zone is called.
            scheduledDate: tz.TZDateTime.from(at, tz.UTC),
            notificationDetails: const NotificationDetails(
              // Its settings on Android list it by the name of the app.
              android: AndroidNotificationDetails('reminders', 'Visado'),
              iOS: DarwinNotificationDetails(),
              macOS: DarwinNotificationDetails(),
            ),
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          );
        }
        return right(unit);
      });

  // Not some hours after midnight, which can be another time when the clocks
  // change.
  static DateTime _momentOn(DateTime day) =>
      DateTime(day.year, day.month, day.day, hour);

  Future<Either<RemindersFailure, Unit>> _run(
    Future<Either<RemindersFailure, Unit>> Function() call,
  ) {
    final result = _running.then((_) async {
      try {
        await _plugin.initialize(settings: _settings);
        return await call();
      } on Object catch (error, stackTrace) {
        _logger.error(
          'Reminders do not work',
          error: error,
          stackTrace: stackTrace,
        );
        return left<RemindersFailure, Unit>(
          const RemindersFailure.unavailable(),
        );
      }
    });
    _running = result;
    return result;
  }
}
