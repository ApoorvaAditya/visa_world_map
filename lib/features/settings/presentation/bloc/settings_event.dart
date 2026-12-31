part of 'settings_bloc.dart';

/// Inputs to [SettingsBloc].
@freezed
sealed class SettingsEvent with _$SettingsEvent {
  /// Load the saved settings.
  const factory started() = SettingsStarted;

  /// The user picked a [palette].
  const factory paletteChanged(MapPalette palette) = SettingsPaletteChanged;

  /// The user picked a [locale].
  const factory localeChanged(LocalePreference locale) = SettingsLocaleChanged;

  /// The user picked [haptics].
  const factory hapticsChanged(HapticsPreference haptics) =
      SettingsHapticsChanged;

  /// The user turned [reminders] on or off.
  const factory remindersChanged(RemindersPreference reminders) =
      SettingsRemindersChanged;
}
