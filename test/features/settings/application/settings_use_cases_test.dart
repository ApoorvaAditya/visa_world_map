import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/settings/application/get_settings.dart';
import 'package:visa_world_map/features/settings/application/update_haptics_preference.dart';
import 'package:visa_world_map/features/settings/application/update_locale_preference.dart';
import 'package:visa_world_map/features/settings/application/update_map_palette.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';

import '../helpers.dart';

class _MockRepository extends Mock implements ISettingsRepository;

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

  test('corrupted settings are overwritten starting from defaults', () async {
    givenStored(left(const SettingsFailure.corruptedData()));
    final expected = AppSettings.defaults.copyWith(locale: languageOf('es'));
    expect(
      await UpdateLocalePreference(repository)(languageOf('es')),
      right<SettingsFailure, AppSettings>(expected),
    );
    verify(() => repository.saveSettings(expected)).called(1);
  });

  test('a storage failure is returned and nothing is saved', () async {
    givenStored(left(const SettingsFailure.storage()));
    expect(
      await UpdateLocalePreference(repository)(languageOf('es')),
      left<SettingsFailure, AppSettings>(const SettingsFailure.storage()),
    );
    verifyNever(() => repository.saveSettings(any()));
  });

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
