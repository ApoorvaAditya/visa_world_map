import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';

part 'app_settings.freezed.dart';

/// The user's app-wide preferences.
@freezed
abstract class AppSettings with _$AppSettings {
  /// Creates settings from already-valid parts.
  const factory({
    required LocalePreference locale,
    required MapPalette palette,
  }) = _AppSettings;

  /// Settings before the user changed anything: the system's
  /// language, and colours from green to red.
  static const AppSettings defaults = AppSettings(
    locale: LocalePreference.system(),
    palette: MapPalette.greenToRed,
  );
}
