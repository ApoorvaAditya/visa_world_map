import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';

part 'map_scene.freezed.dart';

/// What the map is about, which follows from the page that is open.
@freezed
sealed class MapScene with _$MapScene {
  /// Every country as it is today.
  const factory today() = SceneToday;

  /// The same, with the country [code] in the middle.
  const factory country(PlaceCode code) = SceneCountry;

  /// Every country as it will be on [date], when documents have expired.
  const factory later(CalendarDate date) = SceneLater;

  /// Every country as it would be with a document of [kind] from [issuer].
  const factory withIdea(IdeaKind kind, Issuer issuer) = SceneWithIdea;

  /// Only the countries where your document with [id] makes a difference.
  const factory document(UniqueId id) = SceneDocument;

  /// Every country by the hardest way in for you and the friends with [ids].
  const factory friends(ISet<UniqueId> ids) = SceneFriends;
}
