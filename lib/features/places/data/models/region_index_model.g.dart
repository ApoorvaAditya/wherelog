// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'region_index_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegionIndexModel _$RegionIndexModelFromJson(Map<String, dynamic> json) =>
    _RegionIndexModel(
      countries: (json['countries'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$RegionIndexModelToJson(_RegionIndexModel instance) =>
    <String, dynamic>{'countries': instance.countries};
