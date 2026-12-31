// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_code_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShareCodeModel _$ShareCodeModelFromJson(Map<String, dynamic> json) =>
    _ShareCodeModel(
      documents: (json['d'] as List<dynamic>)
          .map((e) => SharedDocumentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShareCodeModelToJson(_ShareCodeModel instance) =>
    <String, dynamic>{'d': instance.documents};

_SharedDocumentModel _$SharedDocumentModelFromJson(Map<String, dynamic> json) =>
    _SharedDocumentModel(
      kind: json['k'] as String,
      country: json['c'] as String,
      issued: json['i'] as String,
      expiry: json['e'] as String?,
      entries: json['n'] as String?,
    );

Map<String, dynamic> _$SharedDocumentModelToJson(
  _SharedDocumentModel instance,
) => <String, dynamic>{
  'k': instance.kind,
  'c': instance.country,
  'i': instance.issued,
  'e': ?instance.expiry,
  'n': ?instance.entries,
};
