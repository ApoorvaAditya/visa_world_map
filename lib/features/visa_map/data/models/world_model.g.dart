// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'world_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorldModel _$WorldModelFromJson(Map<String, dynamic> json) => _WorldModel(
  shapes: (json['shapes'] as List<dynamic>)
      .map((e) => ShapeModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  places: (json['places'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, PositionModel.fromJson(e as Map<String, dynamic>)),
  ),
);

Map<String, dynamic> _$WorldModelToJson(_WorldModel instance) =>
    <String, dynamic>{'shapes': instance.shapes, 'places': instance.places};

_ShapeModel _$ShapeModelFromJson(Map<String, dynamic> json) => _ShapeModel(
  polygons: (json['polygons'] as List<dynamic>)
      .map(
        (e) => (e as List<dynamic>)
            .map(
              (e) =>
                  (e as List<dynamic>).map((e) => (e as num).toInt()).toList(),
            )
            .toList(),
      )
      .toList(),
  code: json['code'] as String?,
);

Map<String, dynamic> _$ShapeModelToJson(_ShapeModel instance) =>
    <String, dynamic>{'polygons': instance.polygons, 'code': instance.code};

_PositionModel _$PositionModelFromJson(Map<String, dynamic> json) =>
    _PositionModel(
      center: (json['center'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      bounds: (json['bounds'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      dot: json['dot'] as bool,
    );

Map<String, dynamic> _$PositionModelToJson(_PositionModel instance) =>
    <String, dynamic>{
      'center': instance.center,
      'bounds': instance.bounds,
      'dot': instance.dot,
    };
