// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CityListModel _$CityListModelFromJson(Map<String, dynamic> json) =>
    _CityListModel(
      cities: (json['cities'] as List<dynamic>)
          .map((e) => CityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CityListModelToJson(_CityListModel instance) =>
    <String, dynamic>{'cities': instance.cities};

_CityModel _$CityModelFromJson(Map<String, dynamic> json) => _CityModel(
  id: (json['id'] as num).toInt(),
  en: json['en'] as String,
  filedUnder: json['in'] as String,
  whereEn: json['where_en'] as String,
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
  es: json['es'] as String?,
  whereEs: json['where_es'] as String?,
);

Map<String, dynamic> _$CityModelToJson(_CityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'en': instance.en,
      'in': instance.filedUnder,
      'where_en': instance.whereEn,
      'lat': instance.lat,
      'lon': instance.lon,
      'es': instance.es,
      'where_es': instance.whereEs,
    };
