// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countries_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountriesModel _$CountriesModelFromJson(Map<String, dynamic> json) =>
    _CountriesModel(
      zones: (json['zones'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ),
      coverage: (json['coverage'] as List<dynamic>)
          .map((e) => CoverageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      places: (json['places'] as List<dynamic>)
          .map((e) => PlaceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CountriesModelToJson(_CountriesModel instance) =>
    <String, dynamic>{
      'zones': instance.zones,
      'coverage': instance.coverage,
      'places': instance.places,
    };

_PlaceModel _$PlaceModelFromJson(Map<String, dynamic> json) => _PlaceModel(
  code: json['code'] as String,
  names: (json['names'] as List<dynamic>).map((e) => e as String).toList(),
  flag: json['flag'] as String?,
  issuesDocuments: json['issuesDocuments'] as bool? ?? false,
);

Map<String, dynamic> _$PlaceModelToJson(_PlaceModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'names': instance.names,
      'flag': instance.flag,
      'issuesDocuments': instance.issuesDocuments,
    };

_CoverageModel _$CoverageModelFromJson(
  Map<String, dynamic> json,
) => _CoverageModel(
  issuers: (json['issuers'] as List<dynamic>).map((e) => e as String).toList(),
  covers: (json['covers'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$CoverageModelToJson(_CoverageModel instance) =>
    <String, dynamic>{'issuers': instance.issuers, 'covers': instance.covers};
