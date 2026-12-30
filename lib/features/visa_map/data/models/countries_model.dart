import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/flag_code.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/data/models/wire.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';

part 'countries_model.freezed.dart';
part 'countries_model.g.dart';

/// `assets/data/countries.json`. Raw and unvalidated.
@freezed
abstract class CountriesModel with _$CountriesModel {
  /// Creates a model from raw fields.
  const factory({
    required Map<String, List<String>> zones,
    required List<CoverageModel> coverage,
    required List<PlaceModel> places,
  }) = _CountriesModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$CountriesModelFromJson(json);

  /// Validates the raw data and adds the rules of [passports]. `None` when
  /// anything is invalid.
  Option<VisaCatalog> toDomain(Map<PlaceCode, PassportRules> passports) =>
      Option.Do(($) {
        final members = <Zone, Set<PlaceCode>>{};
        for (final MapEntry(:key, :value) in zones.entries) {
          members[$(zoneFromWire(key))] = $(placesFromWire(value)).toSet();
        }
        final valid = $(
          Option.traverseList(places, (model) => model.toDomain()),
        );
        return $(
          VisaCatalog.create(
            places: valid,
            zones: members,
            coverage: $(
              Option.traverseList(coverage, (model) => model.toDomain(members)),
            ),
            passports: passports,
          ),
        );
      });
}

/// One entry of `places`. Raw and unvalidated.
@freezed
abstract class PlaceModel with _$PlaceModel {
  /// Creates a model from raw fields.
  const factory({
    required String code,
    required List<String> names,
    String? flag,
    @Default(false) bool issuesDocuments,
  }) = _PlaceModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PlaceModelFromJson(json);

  /// Validates the raw data.
  Option<Place> toDomain() => PlaceCode.create(code).toOption().map2(
    optionalFromWire(flag, FlagCode.create),
    (code, flag) => Place(
      code: code,
      flag: flag,
      searchNames: names.lock,
      issuesDocuments: issuesDocuments,
    ),
  );
}

/// One entry of `coverage`. Raw and unvalidated.
@freezed
abstract class CoverageModel with _$CoverageModel {
  /// Creates a model from raw fields.
  const factory({required List<String> issuers, required List<String> covers}) =
      _CoverageModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$CoverageModelFromJson(json);

  /// Validates the raw data, replacing zones in `covers` by their [zones]
  /// members.
  Option<Coverage> toDomain(Map<Zone, Set<PlaceCode>> zones) => Option.Do(($) {
    final all = $(Option.traverseList(covers, issuerFromWire));
    return Coverage(
      issuers: $(nonEmptyFromWire(issuers, issuerFromWire)),
      covers: $(
        NonEmptyList.fromList([
          for (final covered in all)
            ...switch (covered) {
              IssuerCountry(:final code) => {code},
              IssuerZone(:final zone) => zones[zone] ?? const {},
            },
        ]),
      ),
    );
  });
}
