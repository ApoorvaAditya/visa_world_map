import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';

/// Flutter-side mapping of [MapPalette].
extension MapPalettePresentation on MapPalette {
  /// The matching colours.
  MapColors get colors => switch (this) {
    MapPalette.greenToBlue => MapColors.greenToBlue,
    MapPalette.greenToRed => MapColors.greenToRed,
    MapPalette.colorBlind => MapColors.colorBlind,
  };

  /// Localized label.
  String label(AppLocalizations l10n) => switch (this) {
    MapPalette.greenToBlue => l10n.settingsColorsGreenToBlue,
    MapPalette.greenToRed => l10n.settingsColorsGreenToRed,
    MapPalette.colorBlind => l10n.settingsColorsColorBlind,
  };
}

/// Flutter-side mapping of [HapticsPreference].
extension HapticsPreferencePresentation on HapticsPreference {
  /// Localized label.
  String label(AppLocalizations l10n) => switch (this) {
    HapticsPreference.off => l10n.settingsHapticsOff,
    HapticsPreference.system => l10n.settingsHapticsSystem,
  };
}

/// Flutter-side mapping of [LocalePreference].
extension LocalePreferencePresentation on LocalePreference {
  /// The locale to force, or `null` to follow the system.
  Locale? get locale => switch (this) {
    LocaleSystem() => null,
    LocaleLanguage(:final language) => language.locale,
  };
}

/// Flutter-side mapping of [AppLanguage].
extension AppLanguagePresentation on AppLanguage {
  /// The matching [Locale].
  Locale get locale => Locale(code);
}

/// Localized, user-facing text for [SettingsFailure].
extension SettingsFailureMessage on SettingsFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    SettingsStorageFailure() => l10n.settingsErrorStorage,
    SettingsCorruptedDataFailure() => l10n.settingsErrorCorruptedData,
    SettingsNoNotificationsFailure() => l10n.settingsErrorNoNotifications,
    SettingsRemindersNotStoppedFailure() =>
      l10n.settingsErrorRemindersNotStopped,
  };
}
