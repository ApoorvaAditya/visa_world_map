import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/settings/application/update_settings.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';

/// Saves a new [HapticsPreference] and returns the updated settings.
@injectable
class UpdateHapticsPreference
    implements UseCase<SettingsFailure, AppSettings, HapticsPreference> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ISettingsRepository _repository;

  @override
  Future<Either<SettingsFailure, AppSettings>> call(HapticsPreference params) =>
      updateSettings(_repository, (s) => s.copyWith(haptics: params));
}
