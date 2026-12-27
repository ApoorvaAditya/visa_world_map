import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/settings/application/update_settings.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';

/// Saves a new [MapPalette] and returns the updated settings.
@injectable
class UpdateMapPalette
    implements UseCase<SettingsFailure, AppSettings, MapPalette> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ISettingsRepository _repository;

  @override
  Future<Either<SettingsFailure, AppSettings>> call(MapPalette params) =>
      updateSettings(_repository, (s) => s.copyWith(palette: params));
}
