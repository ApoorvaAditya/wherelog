// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_map_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlaceMapModel {

 List<MapShapeModel> get shapes; int? get scale;
/// Create a copy of PlaceMapModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceMapModelCopyWith<PlaceMapModel> get copyWith => _$PlaceMapModelCopyWithImpl<PlaceMapModel>(this as PlaceMapModel, _$identity);

  /// Serializes this PlaceMapModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaceMapModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceMapModel&&const DeepCollectionEquality().equals(other.shapes, _this.shapes)&&(identical(other.scale, _this.scale) || other.scale == _this.scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceMapModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shapes),_this.scale);
}

@override
String toString() {
  final _this = this as PlaceMapModel;
  return 'PlaceMapModel(shapes: ${_this.shapes}, scale: ${_this.scale})';
}


}

/// @nodoc
abstract mixin class $PlaceMapModelCopyWith<$Res>  {
  factory $PlaceMapModelCopyWith(PlaceMapModel value, $Res Function(PlaceMapModel) _then) = _$PlaceMapModelCopyWithImpl;
@useResult
$Res call({
 List<MapShapeModel> shapes, int? scale
});




}
/// @nodoc
class _$PlaceMapModelCopyWithImpl<$Res>
    implements $PlaceMapModelCopyWith<$Res> {
  _$PlaceMapModelCopyWithImpl(this._self, this._then);

  final PlaceMapModel _self;
  final $Res Function(PlaceMapModel) _then;

/// Create a copy of PlaceMapModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shapes = null,Object? scale = freezed,}) {
  return _then(PlaceMapModel(
shapes: null == shapes ? _self.shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<MapShapeModel>,scale: freezed == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceMapModel].
extension PlaceMapModelPatterns on PlaceMapModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceMapModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceMapModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceMapModel value)  $default,){
final _that = this;
switch (_that) {
case _PlaceMapModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceMapModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceMapModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MapShapeModel> shapes,  int? scale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceMapModel() when $default != null:
return $default(_that.shapes,_that.scale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MapShapeModel> shapes,  int? scale)  $default,) {final _that = this;
switch (_that) {
case _PlaceMapModel():
return $default(_that.shapes,_that.scale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MapShapeModel> shapes,  int? scale)?  $default,) {final _that = this;
switch (_that) {
case _PlaceMapModel() when $default != null:
return $default(_that.shapes,_that.scale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceMapModel extends PlaceMapModel {
  const _PlaceMapModel({required  List<MapShapeModel> shapes, this.scale}): _shapes = shapes,super._();
  factory _PlaceMapModel.fromJson(Map<String, dynamic> json) => _$PlaceMapModelFromJson(json);

 final  List<MapShapeModel> _shapes;
@override List<MapShapeModel> get shapes {
  if (_shapes is EqualUnmodifiableListView) return _shapes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shapes);
}

@override final  int? scale;

/// Create a copy of PlaceMapModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceMapModelCopyWith<_PlaceMapModel> get copyWith => __$PlaceMapModelCopyWithImpl<_PlaceMapModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceMapModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceMapModel&&const DeepCollectionEquality().equals(other.shapes, _shapes)&&(identical(other.scale, scale) || other.scale == scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shapes),scale);
}

@override
String toString() {
    return 'PlaceMapModel(shapes: $shapes, scale: $scale)';
}


}

/// @nodoc
abstract mixin class _$PlaceMapModelCopyWith<$Res> implements $PlaceMapModelCopyWith<$Res> {
  factory _$PlaceMapModelCopyWith(_PlaceMapModel value, $Res Function(_PlaceMapModel) _then) = __$PlaceMapModelCopyWithImpl;
@override @useResult
$Res call({
 List<MapShapeModel> shapes, int? scale
});




}
/// @nodoc
class __$PlaceMapModelCopyWithImpl<$Res>
    implements _$PlaceMapModelCopyWith<$Res> {
  __$PlaceMapModelCopyWithImpl(this._self, this._then);

  final _PlaceMapModel _self;
  final $Res Function(_PlaceMapModel) _then;

/// Create a copy of PlaceMapModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shapes = null,Object? scale = freezed,}) {
  return _then(_PlaceMapModel(
shapes: null == shapes ? _self._shapes : shapes // ignore: cast_nullable_to_non_nullable
as List<MapShapeModel>,scale: freezed == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$MapShapeModel {

 String get en; List<List<List<int>>> get polygons; String? get es; String? get code; String? get fips;
/// Create a copy of MapShapeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapShapeModelCopyWith<MapShapeModel> get copyWith => _$MapShapeModelCopyWithImpl<MapShapeModel>(this as MapShapeModel, _$identity);

  /// Serializes this MapShapeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MapShapeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapShapeModel&&(identical(other.en, _this.en) || other.en == _this.en)&&const DeepCollectionEquality().equals(other.polygons, _this.polygons)&&(identical(other.es, _this.es) || other.es == _this.es)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.fips, _this.fips) || other.fips == _this.fips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MapShapeModel;
  return Object.hash(runtimeType,_this.en,const DeepCollectionEquality().hash(_this.polygons),_this.es,_this.code,_this.fips);
}

@override
String toString() {
  final _this = this as MapShapeModel;
  return 'MapShapeModel(en: ${_this.en}, polygons: ${_this.polygons}, es: ${_this.es}, code: ${_this.code}, fips: ${_this.fips})';
}


}

/// @nodoc
abstract mixin class $MapShapeModelCopyWith<$Res>  {
  factory $MapShapeModelCopyWith(MapShapeModel value, $Res Function(MapShapeModel) _then) = _$MapShapeModelCopyWithImpl;
@useResult
$Res call({
 String en, List<List<List<int>>> polygons, String? es, String? code, String? fips
});




}
/// @nodoc
class _$MapShapeModelCopyWithImpl<$Res>
    implements $MapShapeModelCopyWith<$Res> {
  _$MapShapeModelCopyWithImpl(this._self, this._then);

  final MapShapeModel _self;
  final $Res Function(MapShapeModel) _then;

/// Create a copy of MapShapeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? en = null,Object? polygons = null,Object? es = freezed,Object? code = freezed,Object? fips = freezed,}) {
  return _then(MapShapeModel(
en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,polygons: null == polygons ? _self.polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<List<List<int>>>,es: freezed == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fips: freezed == fips ? _self.fips : fips // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MapShapeModel].
extension MapShapeModelPatterns on MapShapeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapShapeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapShapeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapShapeModel value)  $default,){
final _that = this;
switch (_that) {
case _MapShapeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapShapeModel value)?  $default,){
final _that = this;
switch (_that) {
case _MapShapeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String en,  List<List<List<int>>> polygons,  String? es,  String? code,  String? fips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapShapeModel() when $default != null:
return $default(_that.en,_that.polygons,_that.es,_that.code,_that.fips);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String en,  List<List<List<int>>> polygons,  String? es,  String? code,  String? fips)  $default,) {final _that = this;
switch (_that) {
case _MapShapeModel():
return $default(_that.en,_that.polygons,_that.es,_that.code,_that.fips);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String en,  List<List<List<int>>> polygons,  String? es,  String? code,  String? fips)?  $default,) {final _that = this;
switch (_that) {
case _MapShapeModel() when $default != null:
return $default(_that.en,_that.polygons,_that.es,_that.code,_that.fips);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MapShapeModel extends MapShapeModel {
  const _MapShapeModel({required this.en, required  List<List<List<int>>> polygons, this.es, this.code, this.fips}): _polygons = polygons,super._();
  factory _MapShapeModel.fromJson(Map<String, dynamic> json) => _$MapShapeModelFromJson(json);

@override final  String en;
 final  List<List<List<int>>> _polygons;
@override List<List<List<int>>> get polygons {
  if (_polygons is EqualUnmodifiableListView) return _polygons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_polygons);
}

@override final  String? es;
@override final  String? code;
@override final  String? fips;

/// Create a copy of MapShapeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapShapeModelCopyWith<_MapShapeModel> get copyWith => __$MapShapeModelCopyWithImpl<_MapShapeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MapShapeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapShapeModel&&(identical(other.en, en) || other.en == en)&&const DeepCollectionEquality().equals(other.polygons, _polygons)&&(identical(other.es, es) || other.es == es)&&(identical(other.code, code) || other.code == code)&&(identical(other.fips, fips) || other.fips == fips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,en,const DeepCollectionEquality().hash(_polygons),es,code,fips);
}

@override
String toString() {
    return 'MapShapeModel(en: $en, polygons: $polygons, es: $es, code: $code, fips: $fips)';
}


}

/// @nodoc
abstract mixin class _$MapShapeModelCopyWith<$Res> implements $MapShapeModelCopyWith<$Res> {
  factory _$MapShapeModelCopyWith(_MapShapeModel value, $Res Function(_MapShapeModel) _then) = __$MapShapeModelCopyWithImpl;
@override @useResult
$Res call({
 String en, List<List<List<int>>> polygons, String? es, String? code, String? fips
});




}
/// @nodoc
class __$MapShapeModelCopyWithImpl<$Res>
    implements _$MapShapeModelCopyWith<$Res> {
  __$MapShapeModelCopyWithImpl(this._self, this._then);

  final _MapShapeModel _self;
  final $Res Function(_MapShapeModel) _then;

/// Create a copy of MapShapeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? en = null,Object? polygons = null,Object? es = freezed,Object? code = freezed,Object? fips = freezed,}) {
  return _then(_MapShapeModel(
en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,polygons: null == polygons ? _self._polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<List<List<int>>>,es: freezed == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fips: freezed == fips ? _self.fips : fips // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
