import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/settings/data/models/settings_model.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/l10n/l10n.dart';

void main() {
  group('AppLanguage', () {
    test('matches the shipped translations exactly', () {
      expect(
        AppLanguage.values.map((l) => l.code).toSet(),
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
        reason:
            'Every AppLanguage needs an ARB file and every ARB file needs an '
            'AppLanguage value.',
      );
    });

    test('fromCode only knows shipped languages', () {
      expect(AppLanguage.fromCode('es'), const Some(AppLanguage.spanish));
      expect(AppLanguage.fromCode('fr'), const None());
      expect(AppLanguage.fromCode(''), const None());
    });
  });

  group('SettingsModel', () {
    test('round-trips every valid settings value', () {
      for (final haptics in HapticsPreference.values) {
        final settings = AppSettings.defaults.copyWith(haptics: haptics);
        expect(SettingsModel.fromDomain(settings).toDomain(), Some(settings));
      }
      final locales = [
        const LocalePreference.system(),
        for (final language in AppLanguage.values)
          LocalePreference.language(language),
      ];
      for (final locale in locales) {
        for (final palette in MapPalette.values) {
          final settings = AppSettings(
            locale: locale,
            palette: palette,
            haptics: HapticsPreference.system,
            reminders: RemindersPreference.on,
          );
          expect(SettingsModel.fromDomain(settings).toDomain(), Some(settings));
        }
      }
    });

    test('decodes the documents written by released versions', () {
      // Pinned on-disk format. If this fails, existing users' settings would
      // be lost: add a migration instead of changing these strings.
      // The first versions also had a theme to choose.
      expect(
        SettingsModel.fromJson(const {'theme': 'dark', 'languageCode': 'es'})
            .toDomain(),
        const Some(
          AppSettings(
            locale: LocalePreference.language(AppLanguage.spanish),
            palette: MapPalette.greenToRed,
            haptics: HapticsPreference.off,
            reminders: RemindersPreference.off,
          ),
        ),
      );
      expect(SettingsModel.fromDomain(AppSettings.defaults).toJson(), {
        'languageCode': null,
        'palette': 'green_to_red',
        'haptics': 'off',
        'reminders': 'off',
      });
      final on = AppSettings.defaults.copyWith(
        reminders: RemindersPreference.on,
      );
      expect(SettingsModel.fromDomain(on).reminders, 'on');
      for (final (palette, wire) in [
        (MapPalette.greenToBlue, 'standard'),
        (MapPalette.colorBlind, 'color_blind'),
      ]) {
        final settings = AppSettings.defaults.copyWith(palette: palette);
        expect(SettingsModel.fromDomain(settings).palette, wire);
      }
    });

    test('invalid or unsupported stored values give None', () {
      expect(const SettingsModel(palette: 'neon').toDomain(), const None());
      expect(const SettingsModel(haptics: 'loud').toDomain(), const None());
      expect(const SettingsModel(reminders: 'maybe').toDomain(), const None());
      expect(const SettingsModel(languageCode: 'fr').toDomain(), const None());
    });
  });
}
