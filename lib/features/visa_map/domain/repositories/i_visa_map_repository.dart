import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';

/// Source of the rules and the map. Never throws.
abstract interface class IVisaMapRepository {
  /// Loads everything.
  @useResult
  Future<Either<VisaMapFailure, VisaMapData>> load();
}
