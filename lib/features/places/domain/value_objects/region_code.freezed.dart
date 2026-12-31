// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'region_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegionCode {

 CountryCode get country; String get value;



@override
bool operator ==(Object other) {
  final _this = this as RegionCode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionCode&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as RegionCode;
  return Object.hash(runtimeType,_this.country,_this.value);
}

@override
String toString() {
  final _this = this as RegionCode;
  return 'RegionCode(country: ${_this.country}, value: ${_this.value})';
}


}





/// @nodoc


class _RegionCode extends RegionCode {
  const _RegionCode({required this.country, required this.value}): super._();
  

@override final  CountryCode country;
@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegionCode&&(identical(other.country, country) || other.country == country)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country,value);
}

@override
String toString() {
    return 'RegionCode._internal(country: $country, value: $value)';
}


}




// dart format on
