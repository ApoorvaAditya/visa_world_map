import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/visa_map/data/models/wire.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';

part 'passport_model.freezed.dart';
part 'passport_model.g.dart';

/// `assets/data/passports/index.json`: the passports that have rules.
@freezed
abstract class PassportIndexModel with _$PassportIndexModel {
  /// Creates a model from raw fields.
  const factory({required List<String> passports}) = _PassportIndexModel;

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$PassportIndexModelFromJson(json);
}

/// `assets/data/passports/<code>.json`. Raw and unvalidated.
@freezed
abstract class PassportModel with _$PassportModel {
  /// Creates a model from raw fields.
  const factory({
    required SourceModel source,
    required List<RequirementModel> requirements,
    required List<PerkModel> perks,
  }) = _PassportModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PassportModelFromJson(json);

  /// Validates the raw data. `None` when anything is invalid.
  Option<PassportRules> toDomain() => Option.Do(($) {
    final byPlace = <PlaceCode, List<Requirement>>{};
    for (final model in requirements) {
      byPlace
          .putIfAbsent($(PlaceCode.create(model.code).toOption()), () => [])
          .add($(model.toDomain()));
    }
    final perksByPlace = <PlaceCode, List<Perk>>{};
    for (final model in perks) {
      final perk = $(model.toDomain());
      for (final place in $(placesFromWire(model.places))) {
        perksByPlace.putIfAbsent(place, () => []).add(perk);
      }
    }
    return $(
      PassportRules.create(
        source: $(source.toDomain()),
        requirements: byPlace,
        perks: perksByPlace,
      ),
    );
  });
}

/// `source`. Raw and unvalidated.
@freezed
abstract class SourceModel with _$SourceModel {
  /// Creates a model from raw fields.
  const factory({required String url, required String date}) = _SourceModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$SourceModelFromJson(json);

  /// Validates the raw data.
  Option<RulesSource> toDomain() => HttpUrl.create(url).toOption().map2(
    CalendarDate.parse(date).toOption(),
    (url, date) => RulesSource(url: url, date: date),
  );
}

/// One entry of `requirements`. Raw and unvalidated.
@freezed
abstract class RequirementModel with _$RequirementModel {
  /// Creates a model from raw fields.
  const factory({
    required String code,
    required List<EntryOptionModel> options,
    String? from,
    @Default([]) List<String> notes,
  }) = _RequirementModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$RequirementModelFromJson(json);

  /// Validates the raw data.
  Option<Requirement> toDomain() => Option.Do(
    ($) => Requirement(
      from: $(
        optionalFromWire(from, (raw) => CalendarDate.parse(raw).toOption()),
      ),
      options: $(nonEmptyFromWire(options, (model) => model.toDomain())),
      notes: notes.lock,
    ),
  );
}

/// A visa type with a stay. Raw and unvalidated.
@freezed
abstract class EntryOptionModel with _$EntryOptionModel {
  /// Creates a model from raw fields.
  const factory({
    required String type,
    String? stay,
    Map<String, String>? condition,
  }) = _EntryOptionModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$EntryOptionModelFromJson(json);

  /// Validates the raw data.
  Option<EntryOption> toDomain() => Option.Do(
    ($) => EntryOption(
      type: $(visaTypeFromWire(type)),
      stay: $(optionalFromWire(stay, stayFromWire)),
      condition: $(optionalFromWire(condition, LocalizedText.create)),
    ),
  );
}

/// One entry of `perks`. Raw and unvalidated.
@freezed
abstract class PerkModel with _$PerkModel {
  /// Creates a model from raw fields.
  const factory({
    required List<String> places,
    required List<String> issuers,
    required List<String> accepts,
    required String type,
    String? stay,
    String? minValidity,
    String? maxExpired,
    Map<String, String>? condition,
  }) = _PerkModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PerkModelFromJson(json);

  /// Validates the raw data.
  Option<Perk> toDomain() => Option.Do(
    ($) => Perk(
      issuers: $(nonEmptyFromWire(issuers, issuerFromWire)),
      accepts: $(nonEmptyFromWire(accepts, acceptedFromWire)),
      option: $(
        EntryOptionModel(
          type: type,
          stay: stay,
          condition: condition,
        ).toDomain(),
      ),
      validity: $(_validity()),
    ),
  );

  /// At most one of the two is given: a document cannot be both still valid
  /// for a while and expired.
  Option<RequiredValidity> _validity() => switch ((minValidity, maxExpired)) {
    (null, null) => const Some(RequiredValidity.onTheDay()),
    (final String raw, null) => CalendarPeriod.parse(
      raw,
    ).toOption().map(RequiredValidity.stillFor),
    (null, final String raw) => CalendarPeriod.parse(
      raw,
    ).toOption().map(RequiredValidity.expiredWithin),
    (String(), String()) => const None(),
  };
}
