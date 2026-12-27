// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passport_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PassportIndexModel _$PassportIndexModelFromJson(Map<String, dynamic> json) =>
    _PassportIndexModel(
      passports: (json['passports'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$PassportIndexModelToJson(_PassportIndexModel instance) =>
    <String, dynamic>{'passports': instance.passports};

_PassportModel _$PassportModelFromJson(Map<String, dynamic> json) =>
    _PassportModel(
      source: SourceModel.fromJson(json['source'] as Map<String, dynamic>),
      requirements: (json['requirements'] as List<dynamic>)
          .map((e) => RequirementModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      perks: (json['perks'] as List<dynamic>)
          .map((e) => PerkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PassportModelToJson(_PassportModel instance) =>
    <String, dynamic>{
      'source': instance.source,
      'requirements': instance.requirements,
      'perks': instance.perks,
    };

_SourceModel _$SourceModelFromJson(Map<String, dynamic> json) =>
    _SourceModel(url: json['url'] as String, date: json['date'] as String);

Map<String, dynamic> _$SourceModelToJson(_SourceModel instance) =>
    <String, dynamic>{'url': instance.url, 'date': instance.date};

_RequirementModel _$RequirementModelFromJson(Map<String, dynamic> json) =>
    _RequirementModel(
      code: json['code'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => EntryOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      from: json['from'] as String?,
      notes:
          (json['notes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
    );

Map<String, dynamic> _$RequirementModelToJson(_RequirementModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'options': instance.options,
      'from': instance.from,
      'notes': instance.notes,
    };

_EntryOptionModel _$EntryOptionModelFromJson(Map<String, dynamic> json) =>
    _EntryOptionModel(
      type: json['type'] as String,
      stay: json['stay'] as String?,
      condition: (json['condition'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
    );

Map<String, dynamic> _$EntryOptionModelToJson(_EntryOptionModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'stay': instance.stay,
      'condition': instance.condition,
    };

_PerkModel _$PerkModelFromJson(Map<String, dynamic> json) => _PerkModel(
  places: (json['places'] as List<dynamic>).map((e) => e as String).toList(),
  issuers: (json['issuers'] as List<dynamic>).map((e) => e as String).toList(),
  accepts: (json['accepts'] as List<dynamic>).map((e) => e as String).toList(),
  type: json['type'] as String,
  stay: json['stay'] as String?,
  minValidity: json['minValidity'] as String?,
  maxExpired: json['maxExpired'] as String?,
  condition: (json['condition'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
);

Map<String, dynamic> _$PerkModelToJson(_PerkModel instance) =>
    <String, dynamic>{
      'places': instance.places,
      'issuers': instance.issuers,
      'accepts': instance.accepts,
      'type': instance.type,
      'stay': instance.stay,
      'minValidity': instance.minValidity,
      'maxExpired': instance.maxExpired,
      'condition': instance.condition,
    };
