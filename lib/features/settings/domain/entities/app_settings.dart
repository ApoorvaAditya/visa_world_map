import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';

part 'app_settings.freezed.dart';

/// The user's app-wide preferences.
@freezed
abstract class AppSettings with _$AppSettings {
  /// Creates settings from already-valid parts.
  const factory({
    required LocalePreference locale,
    required MapPalette palette,
    required HapticsPreference haptics,
    required RemindersPreference reminders,
  }) = _AppSettings;

  /// Settings before the user changed anything: the system's
  /// language, colours from green to red, no vibration and
  /// no reminders.
  static const AppSettings defaults = AppSettings(
    locale: LocalePreference.system(),
    palette: MapPalette.greenToRed,
    haptics: HapticsPreference.off,
    reminders: RemindersPreference.off,
  );
}
