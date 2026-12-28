// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'travel_document_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TravelDocumentsModel _$TravelDocumentsModelFromJson(
  Map<String, dynamic> json,
) => _TravelDocumentsModel(
  documents: (json['documents'] as List<dynamic>)
      .map((e) => TravelDocumentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TravelDocumentsModelToJson(
  _TravelDocumentsModel instance,
) => <String, dynamic>{'documents': instance.documents};

_TravelDocumentModel _$TravelDocumentModelFromJson(Map<String, dynamic> json) =>
    _TravelDocumentModel(
      id: json['id'] as String,
      kind: json['kind'] as String,
      issuer: json['issuer'] as String,
      issued: json['issued'] as String?,
      expiry: json['expiry'] as String?,
      entries: json['entries'] as String?,
      duration: json['duration'] as String?,
    );

Map<String, dynamic> _$TravelDocumentModelToJson(
  _TravelDocumentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'issuer': instance.issuer,
  'issued': instance.issued,
  'expiry': instance.expiry,
  'entries': instance.entries,
  'duration': instance.duration,
};
