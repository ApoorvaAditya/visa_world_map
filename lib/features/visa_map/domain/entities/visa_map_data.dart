import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';

part 'visa_map_data.freezed.dart';

/// Everything that comes with the app: the rules and the shapes.
@freezed
abstract class VisaMapData with _$VisaMapData {
  /// Creates the data.
  const factory({required VisaCatalog catalog, required WorldOutline outline}) =
      _VisaMapData;
}
