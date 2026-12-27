import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

part 'place.freezed.dart';

/// A country or territory on the map.
@freezed
abstract class Place with _$Place {
  /// Creates a place.
  const factory({
    required PlaceCode code,

    /// Two-letter code of its flag, when it has one of its own.
    required Option<String> flag,

    /// Extra names to find it by, besides its name in the app's language.
    required List<String> searchNames,

    /// Whether it issues passports, visas and residence permits.
    required bool issuesDocuments,
  }) = _Place;
}
