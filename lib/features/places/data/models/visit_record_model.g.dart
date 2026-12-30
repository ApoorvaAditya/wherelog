// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VisitRecordModel _$VisitRecordModelFromJson(Map<String, dynamic> json) =>
    _VisitRecordModel(
      id: json['id'] as String,
      place: json['place'] as String,
      level: json['level'] as String,
      source: json['source'] as String,
      updatedAt: json['updatedAt'] as String,
      date: json['date'] as String?,
      removed: json['removed'] as bool?,
    );

Map<String, dynamic> _$VisitRecordModelToJson(_VisitRecordModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'place': instance.place,
      'level': instance.level,
      'source': instance.source,
      'updatedAt': instance.updatedAt,
      'date': instance.date,
      'removed': instance.removed,
    };
