import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

part 'map_scene.freezed.dart';

/// What the map is about, which follows from the page that is open.
@freezed
sealed class MapScene with _$MapScene {
  /// Every country as it is today.
  const factory today() = SceneToday;

  /// The same, with the country [code] in the middle.
  const factory country(PlaceCode code) = SceneCountry;
}
