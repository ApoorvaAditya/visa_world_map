import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/repositories/i_visa_map_repository.dart';

/// Loads the rules and the shapes of the map.
@injectable
class LoadVisaMap implements UseCase<VisaMapFailure, VisaMapData, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IVisaMapRepository _repository;

  @override
  Future<Either<VisaMapFailure, VisaMapData>> call(NoParams params) =>
      _repository.load();
}
