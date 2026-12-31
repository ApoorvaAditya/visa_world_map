// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FavoritesModel _$FavoritesModelFromJson(Map<String, dynamic> json) =>
    _FavoritesModel(
      places: (json['places'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$FavoritesModelToJson(_FavoritesModel instance) =>
    <String, dynamic>{'places': instance.places};
