// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detection_use_cases.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfirmDetectedPlaceParams {

 DetectedPlace get place; VisitLevel get level;
/// Create a copy of ConfirmDetectedPlaceParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmDetectedPlaceParamsCopyWith<ConfirmDetectedPlaceParams> get copyWith => _$ConfirmDetectedPlaceParamsCopyWithImpl<ConfirmDetectedPlaceParams>(this as ConfirmDetectedPlaceParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConfirmDetectedPlaceParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmDetectedPlaceParams&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as ConfirmDetectedPlaceParams;
  return Object.hash(runtimeType,_this.place,_this.level);
}

@override
String toString() {
  final _this = this as ConfirmDetectedPlaceParams;
  return 'ConfirmDetectedPlaceParams(place: ${_this.place}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $ConfirmDetectedPlaceParamsCopyWith<$Res>  {
  factory $ConfirmDetectedPlaceParamsCopyWith(ConfirmDetectedPlaceParams value, $Res Function(ConfirmDetectedPlaceParams) _then) = _$ConfirmDetectedPlaceParamsCopyWithImpl;
@useResult
$Res call({
 DetectedPlace place, VisitLevel level
});


$DetectedPlaceCopyWith<$Res> get place;

}
/// @nodoc
class _$ConfirmDetectedPlaceParamsCopyWithImpl<$Res>
    implements $ConfirmDetectedPlaceParamsCopyWith<$Res> {
  _$ConfirmDetectedPlaceParamsCopyWithImpl(this._self, this._then);

  final ConfirmDetectedPlaceParams _self;
  final $Res Function(ConfirmDetectedPlaceParams) _then;

/// Create a copy of ConfirmDetectedPlaceParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? level = null,}) {
  return _then(ConfirmDetectedPlaceParams(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as DetectedPlace,null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,
  ));
}
/// Create a copy of ConfirmDetectedPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectedPlaceCopyWith<$Res> get place {
  
  return $DetectedPlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConfirmDetectedPlaceParams].
extension ConfirmDetectedPlaceParamsPatterns on ConfirmDetectedPlaceParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmDetectedPlaceParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmDetectedPlaceParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmDetectedPlaceParams value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmDetectedPlaceParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmDetectedPlaceParams value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmDetectedPlaceParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DetectedPlace place,  VisitLevel level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmDetectedPlaceParams() when $default != null:
return $default(_that.place,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DetectedPlace place,  VisitLevel level)  $default,) {final _that = this;
switch (_that) {
case _ConfirmDetectedPlaceParams():
return $default(_that.place,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DetectedPlace place,  VisitLevel level)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmDetectedPlaceParams() when $default != null:
return $default(_that.place,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _ConfirmDetectedPlaceParams implements ConfirmDetectedPlaceParams {
  const _ConfirmDetectedPlaceParams(this.place, this.level);
  

@override final  DetectedPlace place;
@override final  VisitLevel level;

/// Create a copy of ConfirmDetectedPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmDetectedPlaceParamsCopyWith<_ConfirmDetectedPlaceParams> get copyWith => __$ConfirmDetectedPlaceParamsCopyWithImpl<_ConfirmDetectedPlaceParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmDetectedPlaceParams&&(identical(other.place, place) || other.place == place)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,level);
}

@override
String toString() {
    return 'ConfirmDetectedPlaceParams(place: $place, level: $level)';
}


}

/// @nodoc
abstract mixin class _$ConfirmDetectedPlaceParamsCopyWith<$Res> implements $ConfirmDetectedPlaceParamsCopyWith<$Res> {
  factory _$ConfirmDetectedPlaceParamsCopyWith(_ConfirmDetectedPlaceParams value, $Res Function(_ConfirmDetectedPlaceParams) _then) = __$ConfirmDetectedPlaceParamsCopyWithImpl;
@override @useResult
$Res call({
 DetectedPlace place, VisitLevel level
});


@override $DetectedPlaceCopyWith<$Res> get place;

}
/// @nodoc
class __$ConfirmDetectedPlaceParamsCopyWithImpl<$Res>
    implements _$ConfirmDetectedPlaceParamsCopyWith<$Res> {
  __$ConfirmDetectedPlaceParamsCopyWithImpl(this._self, this._then);

  final _ConfirmDetectedPlaceParams _self;
  final $Res Function(_ConfirmDetectedPlaceParams) _then;

/// Create a copy of ConfirmDetectedPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? level = null,}) {
  return _then(_ConfirmDetectedPlaceParams(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as DetectedPlace,null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,
  ));
}

/// Create a copy of ConfirmDetectedPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectedPlaceCopyWith<$Res> get place {
  
  return $DetectedPlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

// dart format on
