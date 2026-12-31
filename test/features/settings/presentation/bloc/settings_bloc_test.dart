import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/settings/application/get_settings.dart';
import 'package:visa_world_map/features/settings/application/update_haptics_preference.dart';
import 'package:visa_world_map/features/settings/application/update_locale_preference.dart';
import 'package:visa_world_map/features/settings/application/update_map_palette.dart';
import 'package:visa_world_map/features/settings/application/update_reminders_preference.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';

import '../../helpers.dart';

class _MockGet extends Mock implements GetSettings;

class _MockPalette extends Mock implements UpdateMapPalette;

class _MockHaptics extends Mock implements UpdateHapticsPreference;

class _MockReminders extends Mock implements UpdateRemindersPreference;

class _MockLocale extends Mock implements UpdateLocalePreference;

void main() {
  late _MockGet getSettings;
  late _MockLocale updateLocale;
  late _MockPalette updatePalette;
  late _MockHaptics updateHaptics;
  late _MockReminders updateReminders;

  final spanish = AppSettings.defaults.copyWith(locale: languageOf('es'));

  setUp(() {
    getSettings = _MockGet();
    updateLocale = _MockLocale();
    updatePalette = _MockPalette();
    updateHaptics = _MockHaptics();
    updateReminders = _MockReminders();
  });

  SettingsBloc build() => SettingsBloc(
    getSettings,
    updateLocale,
    updatePalette,
    updateHaptics,
    updateReminders,
  );

  blocTest<SettingsBloc, SettingsState>(
    'started emits the loaded settings',
    setUp: () =>
        when(() => getSettings(const NoParams()))
            .thenAnswer((_) async => right(spanish)),
    build: build,
    act: (bloc) => bloc.add(const SettingsEvent.started()),
    expect: () => [SettingsState.ready(spanish)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'a failed load falls back to defaults and reports the failure',
    setUp: () => when(() => getSettings(const NoParams()))
        .thenAnswer((_) async => left(const SettingsFailure.corruptedData())),
    build: build,
    act: (bloc) => bloc.add(const SettingsEvent.started()),
    expect: () => const [
      SettingsState.ready(
        AppSettings.defaults,
        failure: Some(SettingsFailure.corruptedData()),
      ),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'localeChanged emits the updated settings',
    setUp: () =>
        when(() => updateLocale(languageOf('es')))
            .thenAnswer((_) async => right(spanish)),
    build: build,
    seed: () => const SettingsState.ready(AppSettings.defaults),
    act: (bloc) => bloc.add(SettingsEvent.localeChanged(languageOf('es'))),
    expect: () => [SettingsState.ready(spanish)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'paletteChanged emits the updated settings',
    setUp: () =>
        when(() => updatePalette(MapPalette.colorBlind))
            .thenAnswer((_) async => right(spanish)),
    build: build,
    seed: () => const SettingsState.ready(AppSettings.defaults),
    act: (bloc) =>
        bloc.add(const SettingsEvent.paletteChanged(MapPalette.colorBlind)),
    expect: () => [SettingsState.ready(spanish)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'hapticsChanged emits the updated settings',
    setUp: () =>
        when(() => updateHaptics(HapticsPreference.system))
            .thenAnswer((_) async => right(spanish)),
    build: build,
    seed: () => const SettingsState.ready(AppSettings.defaults),
    act: (bloc) =>
        bloc.add(const SettingsEvent.hapticsChanged(HapticsPreference.system)),
    expect: () => [SettingsState.ready(spanish)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'remindersChanged emits the updated settings',
    setUp: () =>
        when(() => updateReminders(RemindersPreference.on))
            .thenAnswer((_) async => right(spanish)),
    build: build,
    seed: () => const SettingsState.ready(AppSettings.defaults),
    act: (bloc) =>
        bloc.add(const SettingsEvent.remindersChanged(RemindersPreference.on)),
    expect: () => [SettingsState.ready(spanish)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'a failed change keeps the previous settings and reports the failure',
    setUp: () =>
        when(() => updateLocale(languageOf('en')))
            .thenAnswer((_) async => left(const SettingsFailure.storage())),
    build: build,
    seed: () => SettingsState.ready(spanish),
    act: (bloc) => bloc.add(SettingsEvent.localeChanged(languageOf('en'))),
    expect: () => [
      SettingsState.ready(
        spanish,
        failure: const Some(SettingsFailure.storage()),
      ),
    ],
  );
}
