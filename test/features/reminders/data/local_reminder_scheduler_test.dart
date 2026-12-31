import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:visa_world_map/features/reminders/application/schedule_reminders.dart';
import 'package:visa_world_map/features/reminders/data/local_reminder_scheduler.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder_note.dart';
import 'package:visa_world_map/features/reminders/domain/failures/reminders_failure.dart';

import '../../../helpers/fixtures.dart';

class _MockLogger extends Mock implements AppLogger;

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin;

class _MockIos extends Mock implements IOSFlutterLocalNotificationsPlugin;

class _MockMac extends Mock implements MacOSFlutterLocalNotificationsPlugin;

class _MockAndroid extends Mock
    implements AndroidFlutterLocalNotificationsPlugin;

void main() {
  late _MockPlugin plugin;
  late _MockLogger logger;
  late LocalReminderScheduler scheduler;

  setUpAll(() {
    registerFallbackValue(const InitializationSettings());
    registerFallbackValue(tz.TZDateTime.utc(2027));
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.inexactAllowWhileIdle);
  });

  setUp(() {
    plugin = _MockPlugin();
    logger = _MockLogger();
    when(() => plugin.initialize(settings: any(named: 'settings')))
        .thenAnswer((_) async => true);
    when(plugin.cancelAllPendingNotifications).thenAnswer((_) async {});
    when(
      () => plugin.zonedSchedule(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
      ),
    ).thenAnswer((_) async {});
    scheduler = LocalReminderScheduler(
      plugin,
      FakeClock(DateTime(2027, 1, 2, 12)),
      logger,
    );
  });

  ReminderNote note(String day) =>
      ReminderNote(day: dateOf(day), title: 'On $day', body: 'Body');

  /// When and with which title each was handed over.
  List<(int, String, DateTime)> scheduled() {
    final captured = verify(
      () => plugin.zonedSchedule(
        id: captureAny(named: 'id'),
        title: captureAny(named: 'title'),
        body: 'Body',
        scheduledDate: captureAny(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      ),
    ).captured;
    return [
      for (final (index, id) in captured.whereType<int>().indexed)
        (
          id,
          captured.whereType<String>().elementAt(index),
          DateTime.fromMillisecondsSinceEpoch(
            captured
                .whereType<tz.TZDateTime>()
                .elementAt(index)
                .millisecondsSinceEpoch,
          ),
        ),
    ];
  }

  test('replaces the ones to come, at ten in the morning', () async {
    // Ten o'clock today has gone by.
    final result = await ScheduleReminders(scheduler)([
      note('2027-01-02'),
      note('2027-01-03'),
      note('2027-07-01'),
    ]);
    expect(result, right<RemindersFailure, Unit>(unit));
    verify(plugin.cancelAllPendingNotifications).called(1);
    expect(scheduled(), [
      (0, 'On 2027-01-03', DateTime(2027, 1, 3, 10)),
      (1, 'On 2027-07-01', DateTime(2027, 7, 1, 10)),
    ]);
  });

  test('keeps to what iOS takes', () async {
    final _ = await scheduler.replaceAll([
      for (var year = 2028; year < 2028 + 80; year++) note('$year-01-01'),
    ]);
    expect(scheduled(), hasLength(LocalReminderScheduler.most));
  });

  test('one call waits for the other', () async {
    final results = await Future.wait([
      scheduler.replaceAll([note('2027-02-01')]),
      scheduler.replaceAll([]),
    ]);
    expect(results, everyElement(right<RemindersFailure, Unit>(unit)));
    verifyInOrder([
      plugin.cancelAllPendingNotifications,
      () => plugin.zonedSchedule(
        id: 0,
        title: 'On 2027-02-01',
        body: 'Body',
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
      ),
      plugin.cancelAllPendingNotifications,
    ]);
  });

  test('says so when the system does not take them, and goes on', () async {
    when(plugin.cancelAllPendingNotifications).thenThrow(StateError('no'));
    expect(
      await scheduler.replaceAll([]),
      left<RemindersFailure, Unit>(const RemindersFailure.unavailable()),
    );
    verify(
      () => logger.error(
        any(),
        error: any(named: 'error'),
        stackTrace: any(named: 'stackTrace'),
      ),
    ).called(1);
    when(plugin.cancelAllPendingNotifications).thenAnswer((_) async {});
    expect((await scheduler.replaceAll([])).isRight(), isTrue);
  });

  group('asks for permission', () {
    for (final isAllowed in [true, false]) {
      final answer = isAllowed
          ? right<RemindersFailure, Unit>(unit)
          : left<RemindersFailure, Unit>(const RemindersFailure.denied());

      test('on an iPhone: $isAllowed', () async {
        final ios = _MockIos();
        when(() => ios.requestPermissions(alert: true, sound: true))
            .thenAnswer((_) async => isAllowed);
        when(
          plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >,
        ).thenReturn(ios);
        expect(await scheduler.askPermission(), answer);
      });

      test('on a Mac: $isAllowed', () async {
        final mac = _MockMac();
        when(() => mac.requestPermissions(alert: true, sound: true))
            .thenAnswer((_) async => isAllowed);
        when(
          plugin.resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >,
        ).thenReturn(mac);
        expect(await scheduler.askPermission(), answer);
      });

      test('on Android: $isAllowed', () async {
        final android = _MockAndroid();
        when(android.requestNotificationsPermission)
            .thenAnswer((_) async => isAllowed);
        when(
          plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >,
        ).thenReturn(android);
        expect(await scheduler.askPermission(), answer);
      });
    }

    test('and gets none elsewhere', () async {
      expect(
        await scheduler.askPermission(),
        left<RemindersFailure, Unit>(const RemindersFailure.denied()),
      );
    });
  });
}
