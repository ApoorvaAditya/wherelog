// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_place.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MarkPlaceParams {

 PlaceRef get place; VisitLevel get level; Option<CalendarDate> get date; VisitSource get source;
/// Create a copy of MarkPlaceParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkPlaceParamsCopyWith<MarkPlaceParams> get copyWith => _$MarkPlaceParamsCopyWithImpl<MarkPlaceParams>(this as MarkPlaceParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MarkPlaceParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkPlaceParams&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.source, _this.source) || other.source == _this.source));
}


@override
int get hashCode {
  final _this = this as MarkPlaceParams;
  return Object.hash(runtimeType,_this.place,_this.level,_this.date,_this.source);
}

@override
String toString() {
  final _this = this as MarkPlaceParams;
  return 'MarkPlaceParams(place: ${_this.place}, level: ${_this.level}, date: ${_this.date}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $MarkPlaceParamsCopyWith<$Res>  {
  factory $MarkPlaceParamsCopyWith(MarkPlaceParams value, $Res Function(MarkPlaceParams) _then) = _$MarkPlaceParamsCopyWithImpl;
@useResult
$Res call({
 PlaceRef place, VisitLevel level, Option<CalendarDate> date, VisitSource source
});


$PlaceRefCopyWith<$Res> get place;

}
/// @nodoc
class _$MarkPlaceParamsCopyWithImpl<$Res>
    implements $MarkPlaceParamsCopyWith<$Res> {
  _$MarkPlaceParamsCopyWithImpl(this._self, this._then);

  final MarkPlaceParams _self;
  final $Res Function(MarkPlaceParams) _then;

/// Create a copy of MarkPlaceParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? level = null,Object? date = null,Object? source = null,}) {
  return _then(MarkPlaceParams(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VisitSource,
  ));
}
/// Create a copy of MarkPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}


/// Adds pattern-matching-related methods to [MarkPlaceParams].
extension MarkPlaceParamsPatterns on MarkPlaceParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkPlaceParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkPlaceParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkPlaceParams value)  $default,){
final _that = this;
switch (_that) {
case _MarkPlaceParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkPlaceParams value)?  $default,){
final _that = this;
switch (_that) {
case _MarkPlaceParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceRef place,  VisitLevel level,  Option<CalendarDate> date,  VisitSource source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkPlaceParams() when $default != null:
return $default(_that.place,_that.level,_that.date,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceRef place,  VisitLevel level,  Option<CalendarDate> date,  VisitSource source)  $default,) {final _that = this;
switch (_that) {
case _MarkPlaceParams():
return $default(_that.place,_that.level,_that.date,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceRef place,  VisitLevel level,  Option<CalendarDate> date,  VisitSource source)?  $default,) {final _that = this;
switch (_that) {
case _MarkPlaceParams() when $default != null:
return $default(_that.place,_that.level,_that.date,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _MarkPlaceParams implements MarkPlaceParams {
  const _MarkPlaceParams({required this.place, required this.level, required this.date, required this.source});
  

@override final  PlaceRef place;
@override final  VisitLevel level;
@override final  Option<CalendarDate> date;
@override final  VisitSource source;

/// Create a copy of MarkPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkPlaceParamsCopyWith<_MarkPlaceParams> get copyWith => __$MarkPlaceParamsCopyWithImpl<_MarkPlaceParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkPlaceParams&&(identical(other.place, place) || other.place == place)&&(identical(other.level, level) || other.level == level)&&(identical(other.date, date) || other.date == date)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,level,date,source);
}

@override
String toString() {
    return 'MarkPlaceParams(place: $place, level: $level, date: $date, source: $source)';
}


}

/// @nodoc
abstract mixin class _$MarkPlaceParamsCopyWith<$Res> implements $MarkPlaceParamsCopyWith<$Res> {
  factory _$MarkPlaceParamsCopyWith(_MarkPlaceParams value, $Res Function(_MarkPlaceParams) _then) = __$MarkPlaceParamsCopyWithImpl;
@override @useResult
$Res call({
 PlaceRef place, VisitLevel level, Option<CalendarDate> date, VisitSource source
});


@override $PlaceRefCopyWith<$Res> get place;

}
/// @nodoc
class __$MarkPlaceParamsCopyWithImpl<$Res>
    implements _$MarkPlaceParamsCopyWith<$Res> {
  __$MarkPlaceParamsCopyWithImpl(this._self, this._then);

  final _MarkPlaceParams _self;
  final $Res Function(_MarkPlaceParams) _then;

/// Create a copy of MarkPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? level = null,Object? date = null,Object? source = null,}) {
  return _then(_MarkPlaceParams(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VisitSource,
  ));
}

/// Create a copy of MarkPlaceParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

// dart format on
