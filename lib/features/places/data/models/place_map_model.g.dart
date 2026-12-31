// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_map_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlaceMapModel _$PlaceMapModelFromJson(Map<String, dynamic> json) =>
    _PlaceMapModel(
      shapes: (json['shapes'] as List<dynamic>)
          .map((e) => MapShapeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      scale: (json['scale'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PlaceMapModelToJson(_PlaceMapModel instance) =>
    <String, dynamic>{'shapes': instance.shapes, 'scale': instance.scale};

_MapShapeModel _$MapShapeModelFromJson(Map<String, dynamic> json) =>
    _MapShapeModel(
      en: json['en'] as String,
      polygons: (json['polygons'] as List<dynamic>)
          .map(
            (e) => (e as List<dynamic>)
                .map(
                  (e) => (e as List<dynamic>)
                      .map((e) => (e as num).toInt())
                      .toList(),
                )
                .toList(),
          )
          .toList(),
      es: json['es'] as String?,
      code: json['code'] as String?,
      fips: json['fips'] as String?,
    );

Map<String, dynamic> _$MapShapeModelToJson(_MapShapeModel instance) =>
    <String, dynamic>{
      'en': instance.en,
      'polygons': instance.polygons,
      'es': instance.es,
      'code': instance.code,
      'fips': instance.fips,
    };
