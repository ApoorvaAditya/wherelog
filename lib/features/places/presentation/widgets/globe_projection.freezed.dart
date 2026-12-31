// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'globe_projection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GlobeFacing {

 double get longitude; double get latitude;



@override
bool operator ==(Object other) {
  final _this = this as GlobeFacing;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobeFacing&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude));
}


@override
int get hashCode {
  final _this = this as GlobeFacing;
  return Object.hash(runtimeType,_this.longitude,_this.latitude);
}

@override
String toString() {
  final _this = this as GlobeFacing;
  return 'GlobeFacing(longitude: ${_this.longitude}, latitude: ${_this.latitude})';
}


}





/// @nodoc


class _GlobeFacing extends GlobeFacing {
  const _GlobeFacing({required this.longitude, required this.latitude}): super._();
  

@override final  double longitude;
@override final  double latitude;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlobeFacing&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.latitude, latitude) || other.latitude == latitude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,longitude,latitude);
}

@override
String toString() {
    return 'GlobeFacing._internal(longitude: $longitude, latitude: $latitude)';
}


}




// dart format on
