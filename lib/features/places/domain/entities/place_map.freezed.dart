// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_map.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaceName {

 String get en; String get es;
/// Create a copy of PlaceName
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceNameCopyWith<PlaceName> get copyWith => _$PlaceNameCopyWithImpl<PlaceName>(this as PlaceName, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlaceName;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceName&&(identical(other.en, _this.en) || other.en == _this.en)&&(identical(other.es, _this.es) || other.es == _this.es));
}


@override
int get hashCode {
  final _this = this as PlaceName;
  return Object.hash(runtimeType,_this.en,_this.es);
}

@override
String toString() {
  final _this = this as PlaceName;
  return 'PlaceName(en: ${_this.en}, es: ${_this.es})';
}


}

/// @nodoc
abstract mixin class $PlaceNameCopyWith<$Res>  {
  factory $PlaceNameCopyWith(PlaceName value, $Res Function(PlaceName) _then) = _$PlaceNameCopyWithImpl;
@useResult
$Res call({
 String en, String es
});




}
/// @nodoc
class _$PlaceNameCopyWithImpl<$Res>
    implements $PlaceNameCopyWith<$Res> {
  _$PlaceNameCopyWithImpl(this._self, this._then);

  final PlaceName _self;
  final $Res Function(PlaceName) _then;

/// Create a copy of PlaceName
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? en = null,Object? es = null,}) {
  return _then(PlaceName(
en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,es: null == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceName].
extension PlaceNamePatterns on PlaceName {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceName value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceName() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceName value)  $default,){
final _that = this;
switch (_that) {
case _PlaceName():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceName value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceName() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String en,  String es)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceName() when $default != null:
return $default(_that.en,_that.es);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String en,  String es)  $default,) {final _that = this;
switch (_that) {
case _PlaceName():
return $default(_that.en,_that.es);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String en,  String es)?  $default,) {final _that = this;
switch (_that) {
case _PlaceName() when $default != null:
return $default(_that.en,_that.es);case _:
  return null;

}
}

}

/// @nodoc


class _PlaceName implements PlaceName {
  const _PlaceName({required this.en, required this.es});
  

@override final  String en;
@override final  String es;

/// Create a copy of PlaceName
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceNameCopyWith<_PlaceName> get copyWith => __$PlaceNameCopyWithImpl<_PlaceName>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceName&&(identical(other.en, en) || other.en == en)&&(identical(other.es, es) || other.es == es));
}


@override
int get hashCode {
    return Object.hash(runtimeType,en,es);
}

@override
String toString() {
    return 'PlaceName(en: $en, es: $es)';
}


}

/// @nodoc
abstract mixin class _$PlaceNameCopyWith<$Res> implements $PlaceNameCopyWith<$Res> {
  factory _$PlaceNameCopyWith(_PlaceName value, $Res Function(_PlaceName) _then) = __$PlaceNameCopyWithImpl;
@override @useResult
$Res call({
 String en, String es
});




}
/// @nodoc
class __$PlaceNameCopyWithImpl<$Res>
    implements _$PlaceNameCopyWith<$Res> {
  __$PlaceNameCopyWithImpl(this._self, this._then);

  final _PlaceName _self;
  final $Res Function(_PlaceName) _then;

/// Create a copy of PlaceName
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? en = null,Object? es = null,}) {
  return _then(_PlaceName(
en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,es: null == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MapShape {

 PlaceRef get place; PlaceName get name; List<MapPolygon> get polygons; Option<PlaceName> get where; Option<GeoPoint> get point;
/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapShapeCopyWith<MapShape> get copyWith => _$MapShapeCopyWithImpl<MapShape>(this as MapShape, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MapShape;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapShape&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.polygons, _this.polygons)&&(identical(other.where, _this.where) || other.where == _this.where)&&(identical(other.point, _this.point) || other.point == _this.point));
}


@override
int get hashCode {
  final _this = this as MapShape;
  return Object.hash(runtimeType,_this.place,_this.name,const DeepCollectionEquality().hash(_this.polygons),_this.where,_this.point);
}

@override
String toString() {
  final _this = this as MapShape;
  return 'MapShape(place: ${_this.place}, name: ${_this.name}, polygons: ${_this.polygons}, where: ${_this.where}, point: ${_this.point})';
}


}

/// @nodoc
abstract mixin class $MapShapeCopyWith<$Res>  {
  factory $MapShapeCopyWith(MapShape value, $Res Function(MapShape) _then) = _$MapShapeCopyWithImpl;
@useResult
$Res call({
 PlaceRef place, PlaceName name, List<MapPolygon> polygons, Option<PlaceName> where, Option<GeoPoint> point
});


$PlaceRefCopyWith<$Res> get place;$PlaceNameCopyWith<$Res> get name;

}
/// @nodoc
class _$MapShapeCopyWithImpl<$Res>
    implements $MapShapeCopyWith<$Res> {
  _$MapShapeCopyWithImpl(this._self, this._then);

  final MapShape _self;
  final $Res Function(MapShape) _then;

/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? place = null,Object? name = null,Object? polygons = null,Object? where = null,Object? point = null,}) {
  return _then(MapShape(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as PlaceName,polygons: null == polygons ? _self.polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<MapPolygon>,where: null == where ? _self.where : where // ignore: cast_nullable_to_non_nullable
as Option<PlaceName>,point: null == point ? _self.point : point // ignore: cast_nullable_to_non_nullable
as Option<GeoPoint>,
  ));
}
/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceNameCopyWith<$Res> get name {
  
  return $PlaceNameCopyWith<$Res>(_self.name, (value) {
    return _then(_self.copyWith(name: value));
  });
}
}


/// Adds pattern-matching-related methods to [MapShape].
extension MapShapePatterns on MapShape {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapShape value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapShape() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapShape value)  $default,){
final _that = this;
switch (_that) {
case _MapShape():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapShape value)?  $default,){
final _that = this;
switch (_that) {
case _MapShape() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceRef place,  PlaceName name,  List<MapPolygon> polygons,  Option<PlaceName> where,  Option<GeoPoint> point)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapShape() when $default != null:
return $default(_that.place,_that.name,_that.polygons,_that.where,_that.point);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceRef place,  PlaceName name,  List<MapPolygon> polygons,  Option<PlaceName> where,  Option<GeoPoint> point)  $default,) {final _that = this;
switch (_that) {
case _MapShape():
return $default(_that.place,_that.name,_that.polygons,_that.where,_that.point);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceRef place,  PlaceName name,  List<MapPolygon> polygons,  Option<PlaceName> where,  Option<GeoPoint> point)?  $default,) {final _that = this;
switch (_that) {
case _MapShape() when $default != null:
return $default(_that.place,_that.name,_that.polygons,_that.where,_that.point);case _:
  return null;

}
}

}

/// @nodoc


class _MapShape implements MapShape {
  const _MapShape({required this.place, required this.name, required  List<MapPolygon> polygons, this.where = const None(), this.point = const None()}): _polygons = polygons;
  

@override final  PlaceRef place;
@override final  PlaceName name;
 final  List<MapPolygon> _polygons;
@override List<MapPolygon> get polygons {
  if (_polygons is EqualUnmodifiableListView) return _polygons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_polygons);
}

@override@JsonKey() final  Option<PlaceName> where;
@override@JsonKey() final  Option<GeoPoint> point;

/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapShapeCopyWith<_MapShape> get copyWith => __$MapShapeCopyWithImpl<_MapShape>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapShape&&(identical(other.place, place) || other.place == place)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.polygons, _polygons)&&(identical(other.where, where) || other.where == where)&&(identical(other.point, point) || other.point == point));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,name,const DeepCollectionEquality().hash(_polygons),where,point);
}

@override
String toString() {
    return 'MapShape(place: $place, name: $name, polygons: $polygons, where: $where, point: $point)';
}


}

/// @nodoc
abstract mixin class _$MapShapeCopyWith<$Res> implements $MapShapeCopyWith<$Res> {
  factory _$MapShapeCopyWith(_MapShape value, $Res Function(_MapShape) _then) = __$MapShapeCopyWithImpl;
@override @useResult
$Res call({
 PlaceRef place, PlaceName name, List<MapPolygon> polygons, Option<PlaceName> where, Option<GeoPoint> point
});


@override $PlaceRefCopyWith<$Res> get place;@override $PlaceNameCopyWith<$Res> get name;

}
/// @nodoc
class __$MapShapeCopyWithImpl<$Res>
    implements _$MapShapeCopyWith<$Res> {
  __$MapShapeCopyWithImpl(this._self, this._then);

  final _MapShape _self;
  final $Res Function(_MapShape) _then;

/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? place = null,Object? name = null,Object? polygons = null,Object? where = null,Object? point = null,}) {
  return _then(_MapShape(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as PlaceName,polygons: null == polygons ? _self._polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<MapPolygon>,where: null == where ? _self.where : where // ignore: cast_nullable_to_non_nullable
as Option<PlaceName>,point: null == point ? _self.point : point // ignore: cast_nullable_to_non_nullable
as Option<GeoPoint>,
  ));
}

/// Create a copy of MapShape
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}/// Create a copy of MapShape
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
mixin _$PlaceMap {

 MapView get view; List<MapShape> get shapes; List<MapPolygon> get backdrop;
/// Create a copy of PlaceMap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceMapCopyWith<PlaceMap> get copyWith => _$PlaceMapCopyWithImpl<PlaceMap>(this as PlaceMap, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlaceMap;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceMap&&(identical(other.view, _this.view) || other.view == _this.view)&&const DeepCollectionEquality().equals(other.shapes, _this.shapes)&&const DeepCollectionEquality().equals(other.backdrop, _this.backdrop));
}


@override
int get hashCode {
  final _this = this as PlaceMap;
  return Object.hash(runtimeType,_this.view,const DeepCollectionEquality().hash(_this.shapes),const DeepCollectionEquality().hash(_this.backdrop));
}

@override
String toString() {
  final _this = this as PlaceMap;
  return 'PlaceMap(view: ${_this.view}, shapes: ${_this.shapes}, backdrop: ${_this.backdrop})';
}


}

/// @nodoc
abstract mixin class $PlaceMapCopyWith<$Res>  {
  factory $PlaceMapCopyWith(PlaceMap value, $Res Function(PlaceMap) _then) = _$PlaceMapCopyWithImpl;
@useResult
$Res call({
 MapView view, List<MapShape> shapes, List<MapPolygon> backdrop
});




}
/// @nodoc
class _$PlaceMapCopyWithImpl<$Res>
    implements $PlaceMapCopyWith<$Res> {
  _$PlaceMapCopyWithImpl(this._self, this._then);

  final PlaceMap _self;
  final $Res Function(PlaceMap) _then;

/// Create a copy of PlaceMap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? view = null,Object? shapes = null,Object? backdrop = null,}) {
  return _then(PlaceMap(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,shapes: null == shapes ? _self.shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<MapShape>,backdrop: null == backdrop ? _self.backdrop : backdrop // ignore: cast_nullable_to_non_nullable
as List<MapPolygon>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceMap].
extension PlaceMapPatterns on PlaceMap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceMap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceMap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceMap value)  $default,){
final _that = this;
switch (_that) {
case _PlaceMap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceMap value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceMap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MapView view,  List<MapShape> shapes,  List<MapPolygon> backdrop)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceMap() when $default != null:
return $default(_that.view,_that.shapes,_that.backdrop);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MapView view,  List<MapShape> shapes,  List<MapPolygon> backdrop)  $default,) {final _that = this;
switch (_that) {
case _PlaceMap():
return $default(_that.view,_that.shapes,_that.backdrop);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MapView view,  List<MapShape> shapes,  List<MapPolygon> backdrop)?  $default,) {final _that = this;
switch (_that) {
case _PlaceMap() when $default != null:
return $default(_that.view,_that.shapes,_that.backdrop);case _:
  return null;

}
}

}

/// @nodoc


class _PlaceMap implements PlaceMap {
  const _PlaceMap({required this.view, required  List<MapShape> shapes, required  List<MapPolygon> backdrop}): _shapes = shapes,_backdrop = backdrop;
  

@override final  MapView view;
 final  List<MapShape> _shapes;
@override List<MapShape> get shapes {
  if (_shapes is EqualUnmodifiableListView) return _shapes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shapes);
}

 final  List<MapPolygon> _backdrop;
@override List<MapPolygon> get backdrop {
  if (_backdrop is EqualUnmodifiableListView) return _backdrop;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_backdrop);
}


/// Create a copy of PlaceMap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceMapCopyWith<_PlaceMap> get copyWith => __$PlaceMapCopyWithImpl<_PlaceMap>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceMap&&(identical(other.view, view) || other.view == view)&&const DeepCollectionEquality().equals(other.shapes, _shapes)&&const DeepCollectionEquality().equals(other.backdrop, _backdrop));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view,const DeepCollectionEquality().hash(_shapes),const DeepCollectionEquality().hash(_backdrop));
}

@override
String toString() {
    return 'PlaceMap(view: $view, shapes: $shapes, backdrop: $backdrop)';
}


}

/// @nodoc
abstract mixin class _$PlaceMapCopyWith<$Res> implements $PlaceMapCopyWith<$Res> {
  factory _$PlaceMapCopyWith(_PlaceMap value, $Res Function(_PlaceMap) _then) = __$PlaceMapCopyWithImpl;
@override @useResult
$Res call({
 MapView view, List<MapShape> shapes, List<MapPolygon> backdrop
});




}
/// @nodoc
class __$PlaceMapCopyWithImpl<$Res>
    implements _$PlaceMapCopyWith<$Res> {
  __$PlaceMapCopyWithImpl(this._self, this._then);

  final _PlaceMap _self;
  final $Res Function(_PlaceMap) _then;

/// Create a copy of PlaceMap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? shapes = null,Object? backdrop = null,}) {
  return _then(_PlaceMap(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,shapes: null == shapes ? _self._shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<MapShape>,backdrop: null == backdrop ? _self._backdrop : backdrop // ignore: cast_nullable_to_non_nullable
as List<MapPolygon>,
  ));
}


}

// dart format on
