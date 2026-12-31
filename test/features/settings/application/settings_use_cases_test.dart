import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/reminders/domain/failures/reminders_failure.dart';
import 'package:visa_world_map/features/reminders/domain/repositories/i_reminder_scheduler.dart';
import 'package:visa_world_map/features/settings/application/get_settings.dart';
import 'package:visa_world_map/features/settings/application/update_haptics_preference.dart';
import 'package:visa_world_map/features/settings/application/update_locale_preference.dart';
import 'package:visa_world_map/features/settings/application/update_map_palette.dart';
import 'package:visa_world_map/features/settings/application/update_reminders_preference.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';

import '../helpers.dart';

class _MockRepository extends Mock implements ISettingsRepository;

class _MockScheduler extends Mock implements IReminderScheduler;

void main() {
  late _MockRepository repository;

  setUpAll(() => registerFallbackValue(AppSettings.defaults));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.saveSettings(any()))
        .thenAnswer((_) async => right(unit));
  });

  void givenStored(Either<SettingsFailure, AppSettings> result) =>
      when(() => repository.getSettings()).thenAnswer((_) async => result);

  test('GetSettings returns the repository result', () async {
    givenStored(right(AppSettings.defaults));
    expect(
      await GetSettings(repository)(const NoParams()),
      right<SettingsFailure, AppSettings>(AppSettings.defaults),
    );
  });

  test('UpdateLocalePreference saves and returns the new settings', () async {
    givenStored(right(AppSettings.defaults));
    final expected = AppSettings.defaults.copyWith(locale: languageOf('es'));
    expect(
      await UpdateLocalePreference(repository)(languageOf('es')),
      right<SettingsFailure, AppSettings>(expected),
    );
    verify(() => repository.saveSettings(expected)).called(1);
  });

  test('UpdateMapPalette saves and returns the new settings', () async {
    givenStored(right(AppSettings.defaults));
    final expected = AppSettings.defaults.copyWith(
      palette: MapPalette.colorBlind,
    );
    expect(
      await UpdateMapPalette(repository)(MapPalette.colorBlind),
      right<SettingsFailure, AppSettings>(expected),
    );
    verify(() => repository.saveSettings(expected)).called(1);
  });

  test('UpdateHapticsPreference saves and returns the new settings', () async {
    givenStored(right(AppSettings.defaults));
    final expected = AppSettings.defaults.copyWith(
      haptics: HapticsPreference.system,
    );
    expect(
      await UpdateHapticsPreference(repository)(HapticsPreference.system),
      right<SettingsFailure, AppSettings>(expected),
    );
    verify(() => repository.saveSettings(expected)).called(1);
  });

  group('UpdateRemindersPreference', () {
    late _MockScheduler scheduler;
    final on = AppSettings.defaults.copyWith(reminders: RemindersPreference.on);

    setUp(() => scheduler = _MockScheduler());

    Future<Either<SettingsFailure, AppSettings>> set(
      RemindersPreference reminders,
    ) => UpdateRemindersPreference(repository, scheduler)(reminders);

    test('turns them on once notifications are allowed', () async {
      givenStored(right(AppSettings.defaults));
      when(scheduler.askPermission).thenAnswer((_) async => right(unit));
      expect(
        await set(RemindersPreference.on),
        right<SettingsFailure, AppSettings>(on),
      );
      verify(() => repository.saveSettings(on)).called(1);
    });

    test('leaves them off when they are not', () async {
      when(scheduler.askPermission)
          .thenAnswer((_) async => left(const RemindersFailure.denied()));
      expect(
        await set(RemindersPreference.on),
        left<SettingsFailure, AppSettings>(
          const SettingsFailure.noNotifications(),
        ),
      );
      verifyNever(() => repository.saveSettings(any()));
    });

    test('takes the ones to come back when turned off', () async {
      givenStored(right(on));
      when(() => scheduler.replaceAll([])).thenAnswer((_) async => right(unit));
      expect(
        await set(RemindersPreference.off),
        right<SettingsFailure, AppSettings>(AppSettings.defaults),
      );
      verify(() => scheduler.replaceAll([])).called(1);
    });

    test('leaves them on when they cannot be taken back', () async {
      when(() => scheduler.replaceAll([]))
          .thenAnswer((_) async => left(const RemindersFailure.unavailable()));
      expect(
        await set(RemindersPreference.off),
        left<SettingsFailure, AppSettings>(
          const SettingsFailure.remindersNotStopped(),
        ),
      );
      verifyNever(() => repository.saveSettings(any()));
    });
  });

  test('corrupted settings are overwritten starting from defaults', () async {
    givenStored(left(const SettingsFailure.corruptedData()));
    final expected = AppSettings.defaults.copyWith(locale: languageOf('es'));
    expect(
      await UpdateLocalePreference(repository)(languageOf('es')),
      right<SettingsFailure, AppSettings>(expected),
    );
    verify(() => repository.saveSettings(expected)).called(1);
  });

  for (final failure in const [
    SettingsFailure.storage(),
    SettingsFailure.noNotifications(),
    SettingsFailure.remindersNotStopped(),
  ]) {
    test('$failure is returned and nothing is saved', () async {
      givenStored(left(failure));
      expect(
        await UpdateLocalePreference(repository)(languageOf('es')),
        left<SettingsFailure, AppSettings>(failure),
      );
      verifyNever(() => repository.saveSettings(any()));
    });
  }

  test('a save failure is returned', () async {
    givenStored(right(AppSettings.defaults));
    when(() => repository.saveSettings(any()))
        .thenAnswer((_) async => left(const SettingsFailure.storage()));
    expect(
      await UpdateLocalePreference(repository)(languageOf('es')),
      left<SettingsFailure, AppSettings>(const SettingsFailure.storage()),
    );
  });
}
