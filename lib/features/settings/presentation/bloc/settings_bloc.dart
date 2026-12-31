import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/settings/application/get_settings.dart';
import 'package:visa_world_map/features/settings/application/update_haptics_preference.dart';
import 'package:visa_world_map/features/settings/application/update_locale_preference.dart';
import 'package:visa_world_map/features/settings/application/update_map_palette.dart';
import 'package:visa_world_map/features/settings/application/update_reminders_preference.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';

part 'settings_bloc.freezed.dart';
part 'settings_event.dart';
part 'settings_state.dart';

/// App-wide settings. Provided above `MaterialApp` so the language
/// and the colours apply everywhere.
///
/// Once loaded it is always [SettingsReady] with valid settings: a failure
/// keeps the last good (or default) settings and exposes the failure for the
/// UI to report, so a storage problem never blocks the app.
@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  /// Creates the bloc. Dispatch [SettingsEvent.started] to load settings.
  new(
    this._getSettings,
    this._updateLocalePreference,
    this._updateMapPalette,
    this._updateHapticsPreference,
    this._updateRemindersPreference,
  ) : super(const SettingsState.initial()) {
    on<SettingsEvent>(_onEvent, transformer: sequential());
  }

  final GetSettings _getSettings;
  final UpdateLocalePreference _updateLocalePreference;
  final UpdateMapPalette _updateMapPalette;
  final UpdateHapticsPreference _updateHapticsPreference;
  final UpdateRemindersPreference _updateRemindersPreference;

  AppSettings get _current => switch (state) {
    SettingsInitial() => AppSettings.defaults,
    SettingsReady(:final settings) => settings,
  };

  Future<void> _onEvent(SettingsEvent event, Emitter<SettingsState> emit) =>
      switch (event) {
        SettingsStarted() => _apply(_getSettings(const NoParams()), emit),
        SettingsPaletteChanged(:final palette) => _apply(
          _updateMapPalette(palette),
          emit,
        ),
        SettingsLocaleChanged(:final locale) => _apply(
          _updateLocalePreference(locale),
          emit,
        ),
        SettingsHapticsChanged(:final haptics) => _apply(
          _updateHapticsPreference(haptics),
          emit,
        ),
        SettingsRemindersChanged(:final reminders) => _apply(
          _updateRemindersPreference(reminders),
          emit,
        ),
      };

  Future<void> _apply(
    Future<Either<SettingsFailure, AppSettings>> result,
    Emitter<SettingsState> emit,
  ) async {
    final previous = _current;
    emit(
      (await result).match(
        (failure) => SettingsState.ready(previous, failure: Some(failure)),
        SettingsState.ready,
      ),
    );
  }
}
