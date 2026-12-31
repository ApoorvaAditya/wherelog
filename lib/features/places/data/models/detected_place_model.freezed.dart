// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detected_place_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetectedPlaceModel {

 String get place; String get en; String get es; String get seenAt; String? get whereEn; String? get whereEs;
/// Create a copy of DetectedPlaceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectedPlaceModelCopyWith<DetectedPlaceModel> get copyWith => _$DetectedPlaceModelCopyWithImpl<DetectedPlaceModel>(this as DetectedPlaceModel, _$identity);

  /// Serializes this DetectedPlaceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetectedPlaceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectedPlaceModel&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.en, _this.en) || other.en == _this.en)&&(identical(other.es, _this.es) || other.es == _this.es)&&(identical(other.seenAt, _this.seenAt) || other.seenAt == _this.seenAt)&&(identical(other.whereEn, _this.whereEn) || other.whereEn == _this.whereEn)&&(identical(other.whereEs, _this.whereEs) || other.whereEs == _this.whereEs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetectedPlaceModel;
  return Object.hash(runtimeType,_this.place,_this.en,_this.es,_this.seenAt,_this.whereEn,_this.whereEs);
}

@override
String toString() {
  final _this = this as DetectedPlaceModel;
  return 'DetectedPlaceModel(place: ${_this.place}, en: ${_this.en}, es: ${_this.es}, seenAt: ${_this.seenAt}, whereEn: ${_this.whereEn}, whereEs: ${_this.whereEs})';
}


}

/// @nodoc
abstract mixin class $DetectedPlaceModelCopyWith<$Res>  {
  factory $DetectedPlaceModelCopyWith(DetectedPlaceModel value, $Res Function(DetectedPlaceModel) _then) = _$DetectedPlaceModelCopyWithImpl;
@useResult
$Res call({
 String place, String en, String es, String seenAt, String? whereEn, String? whereEs
});




}
/// @nodoc
class _$DetectedPlaceModelCopyWithImpl<$Res>
    implements $DetectedPlaceModelCopyWith<$Res> {
  _$DetectedPlaceModelCopyWithImpl(this._self, this._then);

  final DetectedPlaceModel _self;
  final $Res Function(DetectedPlaceModel) _then;

/// Create a copy of DetectedPlaceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? en = null,Object? es = null,Object? seenAt = null,Object? whereEn = freezed,Object? whereEs = freezed,}) {
  return _then(DetectedPlaceModel(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,es: null == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String,seenAt: null == seenAt ? _self.seenAt : seenAt // ignore: cast_nullable_to_non_nullable
as String,whereEn: freezed == whereEn ? _self.whereEn : whereEn // ignore: cast_nullable_to_non_nullable
as String?,whereEs: freezed == whereEs ? _self.whereEs : whereEs // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DetectedPlaceModel].
extension DetectedPlaceModelPatterns on DetectedPlaceModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetectedPlaceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetectedPlaceModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetectedPlaceModel value)  $default,){
final _that = this;
switch (_that) {
case _DetectedPlaceModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetectedPlaceModel value)?  $default,){
final _that = this;
switch (_that) {
case _DetectedPlaceModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String place,  String en,  String es,  String seenAt,  String? whereEn,  String? whereEs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetectedPlaceModel() when $default != null:
return $default(_that.place,_that.en,_that.es,_that.seenAt,_that.whereEn,_that.whereEs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String place,  String en,  String es,  String seenAt,  String? whereEn,  String? whereEs)  $default,) {final _that = this;
switch (_that) {
case _DetectedPlaceModel():
return $default(_that.place,_that.en,_that.es,_that.seenAt,_that.whereEn,_that.whereEs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String place,  String en,  String es,  String seenAt,  String? whereEn,  String? whereEs)?  $default,) {final _that = this;
switch (_that) {
case _DetectedPlaceModel() when $default != null:
return $default(_that.place,_that.en,_that.es,_that.seenAt,_that.whereEn,_that.whereEs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetectedPlaceModel extends DetectedPlaceModel {
  const _DetectedPlaceModel({required this.place, required this.en, required this.es, required this.seenAt, this.whereEn, this.whereEs}): super._();
  factory _DetectedPlaceModel.fromJson(Map<String, dynamic> json) => _$DetectedPlaceModelFromJson(json);

@override final  String place;
@override final  String en;
@override final  String es;
@override final  String seenAt;
@override final  String? whereEn;
@override final  String? whereEs;

/// Create a copy of DetectedPlaceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetectedPlaceModelCopyWith<_DetectedPlaceModel> get copyWith => __$DetectedPlaceModelCopyWithImpl<_DetectedPlaceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetectedPlaceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetectedPlaceModel&&(identical(other.place, place) || other.place == place)&&(identical(other.en, en) || other.en == en)&&(identical(other.es, es) || other.es == es)&&(identical(other.seenAt, seenAt) || other.seenAt == seenAt)&&(identical(other.whereEn, whereEn) || other.whereEn == whereEn)&&(identical(other.whereEs, whereEs) || other.whereEs == whereEs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,place,en,es,seenAt,whereEn,whereEs);
}

@override
String toString() {
    return 'DetectedPlaceModel(place: $place, en: $en, es: $es, seenAt: $seenAt, whereEn: $whereEn, whereEs: $whereEs)';
}


}

/// @nodoc
abstract mixin class _$DetectedPlaceModelCopyWith<$Res> implements $DetectedPlaceModelCopyWith<$Res> {
  factory _$DetectedPlaceModelCopyWith(_DetectedPlaceModel value, $Res Function(_DetectedPlaceModel) _then) = __$DetectedPlaceModelCopyWithImpl;
@override @useResult
$Res call({
 String place, String en, String es, String seenAt, String? whereEn, String? whereEs
});




}
/// @nodoc
class __$DetectedPlaceModelCopyWithImpl<$Res>
    implements _$DetectedPlaceModelCopyWith<$Res> {
  __$DetectedPlaceModelCopyWithImpl(this._self, this._then);

  final _DetectedPlaceModel _self;
  final $Res Function(_DetectedPlaceModel) _then;

/// Create a copy of DetectedPlaceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? en = null,Object? es = null,Object? seenAt = null,Object? whereEn = freezed,Object? whereEs = freezed,}) {
  return _then(_DetectedPlaceModel(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,es: null == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String,seenAt: null == seenAt ? _self.seenAt : seenAt // ignore: cast_nullable_to_non_nullable
as String,whereEn: freezed == whereEn ? _self.whereEn : whereEn // ignore: cast_nullable_to_non_nullable
as String?,whereEs: freezed == whereEs ? _self.whereEs : whereEs // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
