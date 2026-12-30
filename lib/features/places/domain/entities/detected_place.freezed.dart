// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detected_place.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocatedPlace {

 PlaceRef get place; PlaceName get name; Option<PlaceName> get where;
/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocatedPlaceCopyWith<LocatedPlace> get copyWith => _$LocatedPlaceCopyWithImpl<LocatedPlace>(this as LocatedPlace, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocatedPlace;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocatedPlace&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.where, _this.where) || other.where == _this.where));
}


@override
int get hashCode {
  final _this = this as LocatedPlace;
  return Object.hash(runtimeType,_this.place,_this.name,_this.where);
}

@override
String toString() {
  final _this = this as LocatedPlace;
  return 'LocatedPlace(place: ${_this.place}, name: ${_this.name}, where: ${_this.where})';
}


}

/// @nodoc
abstract mixin class $LocatedPlaceCopyWith<$Res>  {
  factory $LocatedPlaceCopyWith(LocatedPlace value, $Res Function(LocatedPlace) _then) = _$LocatedPlaceCopyWithImpl;
@useResult
$Res call({
 PlaceRef place, PlaceName name, Option<PlaceName> where
});


$PlaceRefCopyWith<$Res> get place;$PlaceNameCopyWith<$Res> get name;

}
/// @nodoc
class _$LocatedPlaceCopyWithImpl<$Res>
    implements $LocatedPlaceCopyWith<$Res> {
  _$LocatedPlaceCopyWithImpl(this._self, this._then);

  final LocatedPlace _self;
  final $Res Function(LocatedPlace) _then;

/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? name = null,Object? where = null,}) {
  return _then(LocatedPlace(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as PlaceName,where: null == where ? _self.where : where // ignore: cast_nullable_to_non_nullable
as Option<PlaceName>,
  ));
}
/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceNameCopyWith<$Res> get name {
  
  return $PlaceNameCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}
}


/// Adds pattern-matching-related methods to [LocatedPlace].
extension LocatedPlacePatterns on LocatedPlace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocatedPlace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocatedPlace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocatedPlace value)  $default,){
final _that = this;
switch (_that) {
case _LocatedPlace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocatedPlace value)?  $default,){
final _that = this;
switch (_that) {
case _LocatedPlace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceRef place,  PlaceName name,  Option<PlaceName> where)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocatedPlace() when $default != null:
return $default(_that.place,_that.name,_that.where);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceRef place,  PlaceName name,  Option<PlaceName> where)  $default,) {final _that = this;
switch (_that) {
case _LocatedPlace():
return $default(_that.place,_that.name,_that.where);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceRef place,  PlaceName name,  Option<PlaceName> where)?  $default,) {final _that = this;
switch (_that) {
case _LocatedPlace() when $default != null:
return $default(_that.place,_that.name,_that.where);case _:
  return null;

}
}

}

/// @nodoc


class _LocatedPlace implements LocatedPlace {
  const _LocatedPlace({required this.place, required this.name, required this.where});
  

@override final  PlaceRef place;
@override final  PlaceName name;
@override final  Option<PlaceName> where;

/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocatedPlaceCopyWith<_LocatedPlace> get copyWith => __$LocatedPlaceCopyWithImpl<_LocatedPlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocatedPlace&&(identical(other.place, place) || other.place == place)&&(identical(other.name, name) || other.name == name)&&(identical(other.where, where) || other.where == where));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,name,where);
}

@override
String toString() {
    return 'LocatedPlace(place: $place, name: $name, where: $where)';
}


}

/// @nodoc
abstract mixin class _$LocatedPlaceCopyWith<$Res> implements $LocatedPlaceCopyWith<$Res> {
  factory _$LocatedPlaceCopyWith(_LocatedPlace value, $Res Function(_LocatedPlace) _then) = __$LocatedPlaceCopyWithImpl;
@override @useResult
$Res call({
 PlaceRef place, PlaceName name, Option<PlaceName> where
});


@override $PlaceRefCopyWith<$Res> get place;@override $PlaceNameCopyWith<$Res> get name;

}
/// @nodoc
class __$LocatedPlaceCopyWithImpl<$Res>
    implements _$LocatedPlaceCopyWith<$Res> {
  __$LocatedPlaceCopyWithImpl(this._self, this._then);

  final _LocatedPlace _self;
  final $Res Function(_LocatedPlace) _then;

/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? name = null,Object? where = null,}) {
  return _then(_LocatedPlace(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as PlaceName,where: null == where ? _self.where : where // ignore: cast_nullable_to_non_nullable
as Option<PlaceName>,
  ));
}

/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}/// Create a copy of LocatedPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceNameCopyWith<$Res> get name {
  
  return $PlaceNameCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}
}

/// @nodoc
mixin _$DetectedPlace {

 LocatedPlace get located; DateTime get seenAt;
/// Create a copy of DetectedPlace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectedPlaceCopyWith<DetectedPlace> get copyWith => _$DetectedPlaceCopyWithImpl<DetectedPlace>(this as DetectedPlace, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DetectedPlace;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectedPlace&&(identical(other.located, _this.located) || other.located == _this.located)&&(identical(other.seenAt, _this.seenAt) || other.seenAt == _this.seenAt));
}


@override
int get hashCode {
  final _this = this as DetectedPlace;
  return Object.hash(runtimeType,_this.located,_this.seenAt);
}

@override
String toString() {
  final _this = this as DetectedPlace;
  return 'DetectedPlace(located: ${_this.located}, seenAt: ${_this.seenAt})';
}


}

/// @nodoc
abstract mixin class $DetectedPlaceCopyWith<$Res>  {
  factory $DetectedPlaceCopyWith(DetectedPlace value, $Res Function(DetectedPlace) _then) = _$DetectedPlaceCopyWithImpl;
@useResult
$Res call({
 LocatedPlace located, DateTime seenAt
});


$LocatedPlaceCopyWith<$Res> get located;

}
/// @nodoc
class _$DetectedPlaceCopyWithImpl<$Res>
    implements $DetectedPlaceCopyWith<$Res> {
  _$DetectedPlaceCopyWithImpl(this._self, this._then);

  final DetectedPlace _self;
  final $Res Function(DetectedPlace) _then;

/// Create a copy of DetectedPlace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? located = null,Object? seenAt = null,}) {
  return _then(DetectedPlace(
null == located ? _self.located : located // ignore: cast_nullable_to_non_nullable
as LocatedPlace,null == seenAt ? _self.seenAt : seenAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of DetectedPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocatedPlaceCopyWith<$Res> get located {
  
  return $LocatedPlaceCopyWith<$Res>(_self.located, (value) {
    return _then(_self.copyWith(located: value));
  });
}
}


/// Adds pattern-matching-related methods to [DetectedPlace].
extension DetectedPlacePatterns on DetectedPlace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetectedPlace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetectedPlace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetectedPlace value)  $default,){
final _that = this;
switch (_that) {
case _DetectedPlace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetectedPlace value)?  $default,){
final _that = this;
switch (_that) {
case _DetectedPlace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocatedPlace located,  DateTime seenAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetectedPlace() when $default != null:
return $default(_that.located,_that.seenAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocatedPlace located,  DateTime seenAt)  $default,) {final _that = this;
switch (_that) {
case _DetectedPlace():
return $default(_that.located,_that.seenAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocatedPlace located,  DateTime seenAt)?  $default,) {final _that = this;
switch (_that) {
case _DetectedPlace() when $default != null:
return $default(_that.located,_that.seenAt);case _:
  return null;

}
}

}

/// @nodoc


class _DetectedPlace implements DetectedPlace {
  const _DetectedPlace(this.located, this.seenAt);
  

@override final  LocatedPlace located;
@override final  DateTime seenAt;

/// Create a copy of DetectedPlace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetectedPlaceCopyWith<_DetectedPlace> get copyWith => __$DetectedPlaceCopyWithImpl<_DetectedPlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetectedPlace&&(identical(other.located, located) || other.located == located)&&(identical(other.seenAt, seenAt) || other.seenAt == seenAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,located,seenAt);
}

@override
String toString() {
    return 'DetectedPlace(located: $located, seenAt: $seenAt)';
}


}

/// @nodoc
abstract mixin class _$DetectedPlaceCopyWith<$Res> implements $DetectedPlaceCopyWith<$Res> {
  factory _$DetectedPlaceCopyWith(_DetectedPlace value, $Res Function(_DetectedPlace) _then) = __$DetectedPlaceCopyWithImpl;
@override @useResult
$Res call({
 LocatedPlace located, DateTime seenAt
});


@override $LocatedPlaceCopyWith<$Res> get located;

}
/// @nodoc
class __$DetectedPlaceCopyWithImpl<$Res>
    implements _$DetectedPlaceCopyWith<$Res> {
  __$DetectedPlaceCopyWithImpl(this._self, this._then);

  final _DetectedPlace _self;
  final $Res Function(_DetectedPlace) _then;

/// Create a copy of DetectedPlace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? located = null,Object? seenAt = null,}) {
  return _then(_DetectedPlace(
null == located ? _self.located : located // ignore: cast_nullable_to_non_nullable
as LocatedPlace,null == seenAt ? _self.seenAt : seenAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of DetectedPlace
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocatedPlaceCopyWith<$Res> get located {
  
  return $LocatedPlaceCopyWith<$Res>(_self.located, (value) {
    return _then(_self.copyWith(located: value));
  });
}
}

/// @nodoc
mixin _$Detection {

 bool get on; List<DetectedPlace> get pending;
/// Create a copy of Detection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionCopyWith<Detection> get copyWith => _$DetectionCopyWithImpl<Detection>(this as Detection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Detection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Detection&&(identical(other.on, _this.on) || other.on == _this.on)&&const DeepCollectionEquality().equals(other.pending, _this.pending));
}


@override
int get hashCode {
  final _this = this as Detection;
  return Object.hash(runtimeType,_this.on,const DeepCollectionEquality().hash(_this.pending));
}

@override
String toString() {
  final _this = this as Detection;
  return 'Detection(on: ${_this.on}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $DetectionCopyWith<$Res>  {
  factory $DetectionCopyWith(Detection value, $Res Function(Detection) _then) = _$DetectionCopyWithImpl;
@useResult
$Res call({
 bool on, List<DetectedPlace> pending
});




}
/// @nodoc
class _$DetectionCopyWithImpl<$Res>
    implements $DetectionCopyWith<$Res> {
  _$DetectionCopyWithImpl(this._self, this._then);

  final Detection _self;
  final $Res Function(Detection) _then;

/// Create a copy of Detection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? on = null,Object? pending = null,}) {
  return _then(Detection(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<DetectedPlace>,
  ));
}

}


/// Adds pattern-matching-related methods to [Detection].
extension DetectionPatterns on Detection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Detection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Detection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Detection value)  $default,){
final _that = this;
switch (_that) {
case _Detection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Detection value)?  $default,){
final _that = this;
switch (_that) {
case _Detection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool on,  List<DetectedPlace> pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Detection() when $default != null:
return $default(_that.on,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool on,  List<DetectedPlace> pending)  $default,) {final _that = this;
switch (_that) {
case _Detection():
return $default(_that.on,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool on,  List<DetectedPlace> pending)?  $default,) {final _that = this;
switch (_that) {
case _Detection() when $default != null:
return $default(_that.on,_that.pending);case _:
  return null;

}
}

}

/// @nodoc


class _Detection implements Detection {
  const _Detection({required this.on, required  List<DetectedPlace> pending}): _pending = pending;
  

@override final  bool on;
 final  List<DetectedPlace> _pending;
@override List<DetectedPlace> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}


/// Create a copy of Detection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetectionCopyWith<_Detection> get copyWith => __$DetectionCopyWithImpl<_Detection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Detection&&(identical(other.on, on) || other.on == on)&&const DeepCollectionEquality().equals(other.pending, _pending));
}


@override
int get hashCode {
    return Object.hash(runtimeType,on,const DeepCollectionEquality().hash(_pending));
}

@override
String toString() {
    return 'Detection(on: $on, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$DetectionCopyWith<$Res> implements $DetectionCopyWith<$Res> {
  factory _$DetectionCopyWith(_Detection value, $Res Function(_Detection) _then) = __$DetectionCopyWithImpl;
@override @useResult
$Res call({
 bool on, List<DetectedPlace> pending
});




}
/// @nodoc
class __$DetectionCopyWithImpl<$Res>
    implements _$DetectionCopyWith<$Res> {
  __$DetectionCopyWithImpl(this._self, this._then);

  final _Detection _self;
  final $Res Function(_Detection) _then;

/// Create a copy of Detection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? on = null,Object? pending = null,}) {
  return _then(_Detection(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<DetectedPlace>,
  ));
}


}

// dart format on
