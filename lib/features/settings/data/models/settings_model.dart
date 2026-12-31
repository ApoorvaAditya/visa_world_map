import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';

part 'settings_model.freezed.dart';
part 'settings_model.g.dart';

/// Storage representation of [AppSettings]. Raw and unvalidated.
@freezed
abstract class SettingsModel with _$SettingsModel {
  /// Creates a model from raw fields. A `null` [languageCode] means "follow
  /// the system", a `null` [palette], [haptics] or [reminders] the
  /// one of [AppSettings.defaults].
  const factory({
    String? languageCode,
    String? palette,
    String? haptics,
    String? reminders,
  }) = _SettingsModel;

  const new _();

  /// Builds a model from domain [settings]. Cannot fail.
  factory fromDomain(AppSettings settings) => SettingsModel(
    languageCode: switch (settings.locale) {
      LocaleSystem() => null,
      LocaleLanguage(:final language) => language.code,
    },
    palette: _paletteToWire(settings.palette),
    haptics: _hapticsToWire(settings.haptics),
    reminders: _remindersToWire(settings.reminders),
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$SettingsModelFromJson(json);

  /// Validates the raw data. `None` when any field is invalid.
  Option<AppSettings> toDomain() => Option.Do(
    ($) => AppSettings(
      locale: $(_locale()),
      palette: $(_paletteFromWire(palette)),
      haptics: $(_hapticsFromWire(haptics)),
      reminders: $(_remindersFromWire(reminders)),
    ),
  );

  Option<LocalePreference> _locale() => switch (languageCode) {
    null => const Some(LocalePreference.system()),
    final String code => AppLanguage.fromCode(
      code,
    ).map(LocalePreference.language),
  };
}

// The stored spelling of each palette. Spelled out, not `Enum.name`: stored
// data must survive renaming the enum and obfuscated release builds. Pinned
// by `settings_domain_test.dart`.
String _paletteToWire(MapPalette palette) => switch (palette) {
  MapPalette.greenToBlue => 'standard',
  MapPalette.greenToRed => 'green_to_red',
  MapPalette.colorBlind => 'color_blind',
};

Option<MapPalette> _paletteFromWire(String? wire) => switch (wire) {
  null => Some(AppSettings.defaults.palette),
  // Its first name.
  'standard' => const Some(MapPalette.greenToBlue),
  'green_to_red' => const Some(MapPalette.greenToRed),
  'color_blind' => const Some(MapPalette.colorBlind),
  _ => const None(),
};

String _hapticsToWire(HapticsPreference haptics) => switch (haptics) {
  HapticsPreference.off => 'off',
  HapticsPreference.system => 'system',
};

Option<HapticsPreference> _hapticsFromWire(String? wire) => switch (wire) {
  null => Some(AppSettings.defaults.haptics),
  'off' => const Some(HapticsPreference.off),
  'system' => const Some(HapticsPreference.system),
  _ => const None(),
};

String _remindersToWire(RemindersPreference reminders) => switch (reminders) {
  RemindersPreference.off => 'off',
  RemindersPreference.on => 'on',
};

Option<RemindersPreference> _remindersFromWire(String? wire) => switch (wire) {
  null => Some(AppSettings.defaults.reminders),
  'off' => const Some(RemindersPreference.off),
  'on' => const Some(RemindersPreference.on),
  _ => const None(),
};
