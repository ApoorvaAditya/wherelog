// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detected_place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DetectedPlaceModel _$DetectedPlaceModelFromJson(Map<String, dynamic> json) =>
    _DetectedPlaceModel(
      place: json['place'] as String,
      en: json['en'] as String,
      es: json['es'] as String,
      seenAt: json['seenAt'] as String,
      whereEn: json['whereEn'] as String?,
      whereEs: json['whereEs'] as String?,
    );

Map<String, dynamic> _$DetectedPlaceModelToJson(_DetectedPlaceModel instance) =>
    <String, dynamic>{
      'place': instance.place,
      'en': instance.en,
      'es': instance.es,
      'seenAt': instance.seenAt,
      'whereEn': instance.whereEn,
      'whereEs': instance.whereEs,
    };
