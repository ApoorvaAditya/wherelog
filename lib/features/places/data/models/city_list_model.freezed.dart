// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'city_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CityListModel {

 List<CityModel> get cities;
/// Create a copy of CityListModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityListModelCopyWith<CityListModel> get copyWith => _$CityListModelCopyWithImpl<CityListModel>(this as CityListModel, _$identity);

  /// Serializes this CityListModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CityListModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CityListModel&&const DeepCollectionEquality().equals(other.cities, _this.cities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CityListModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.cities));
}

@override
String toString() {
  final _this = this as CityListModel;
  return 'CityListModel(cities: ${_this.cities})';
}


}

/// @nodoc
abstract mixin class $CityListModelCopyWith<$Res>  {
  factory $CityListModelCopyWith(CityListModel value, $Res Function(CityListModel) _then) = _$CityListModelCopyWithImpl;
@useResult
$Res call({
 List<CityModel> cities
});




}
/// @nodoc
class _$CityListModelCopyWithImpl<$Res>
    implements $CityListModelCopyWith<$Res> {
  _$CityListModelCopyWithImpl(this._self, this._then);

  final CityListModel _self;
  final $Res Function(CityListModel) _then;

/// Create a copy of CityListModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cities = null,}) {
  return _then(CityListModel(
cities: null == cities ? _self.cities : cities // ignore: cast_nullable_to_non_nullable
as List<CityModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CityListModel].
extension CityListModelPatterns on CityListModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CityListModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CityListModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CityListModel value)  $default,){
final _that = this;
switch (_that) {
case _CityListModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CityListModel value)?  $default,){
final _that = this;
switch (_that) {
case _CityListModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CityModel> cities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CityListModel() when $default != null:
return $default(_that.cities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CityModel> cities)  $default,) {final _that = this;
switch (_that) {
case _CityListModel():
return $default(_that.cities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CityModel> cities)?  $default,) {final _that = this;
switch (_that) {
case _CityListModel() when $default != null:
return $default(_that.cities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CityListModel extends CityListModel {
  const _CityListModel({required  List<CityModel> cities}): _cities = cities,super._();
  factory _CityListModel.fromJson(Map<String, dynamic> json) => _$CityListModelFromJson(json);

 final  List<CityModel> _cities;
@override List<CityModel> get cities {
  if (_cities is EqualUnmodifiableListView) return _cities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cities);
}


/// Create a copy of CityListModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CityListModelCopyWith<_CityListModel> get copyWith => __$CityListModelCopyWithImpl<_CityListModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CityListModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CityListModel&&const DeepCollectionEquality().equals(other.cities, _cities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_cities));
}

@override
String toString() {
    return 'CityListModel(cities: $cities)';
}


}

/// @nodoc
abstract mixin class _$CityListModelCopyWith<$Res> implements $CityListModelCopyWith<$Res> {
  factory _$CityListModelCopyWith(_CityListModel value, $Res Function(_CityListModel) _then) = __$CityListModelCopyWithImpl;
@override @useResult
$Res call({
 List<CityModel> cities
});




}
/// @nodoc
class __$CityListModelCopyWithImpl<$Res>
    implements _$CityListModelCopyWith<$Res> {
  __$CityListModelCopyWithImpl(this._self, this._then);

  final _CityListModel _self;
  final $Res Function(_CityListModel) _then;

/// Create a copy of CityListModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cities = null,}) {
  return _then(_CityListModel(
cities: null == cities ? _self._cities : cities // ignore: cast_nullable_to_non_nullable
as List<CityModel>,
  ));
}


}


/// @nodoc
mixin _$CityModel {

 int get id; String get en;@JsonKey(name: 'in') String get filedUnder;@JsonKey(name: 'where_en') String get whereEn; double get lat; double get lon; String? get es;@JsonKey(name: 'where_es') String? get whereEs;
/// Create a copy of CityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityModelCopyWith<CityModel> get copyWith => _$CityModelCopyWithImpl<CityModel>(this as CityModel, _$identity);

  /// Serializes this CityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CityModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CityModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.en, _this.en) || other.en == _this.en)&&(identical(other.filedUnder, _this.filedUnder) || other.filedUnder == _this.filedUnder)&&(identical(other.whereEn, _this.whereEn) || other.whereEn == _this.whereEn)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.es, _this.es) || other.es == _this.es)&&(identical(other.whereEs, _this.whereEs) || other.whereEs == _this.whereEs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CityModel;
  return Object.hash(runtimeType,_this.id,_this.en,_this.filedUnder,_this.whereEn,_this.lat,_this.lon,_this.es,_this.whereEs);
}

@override
String toString() {
  final _this = this as CityModel;
  return 'CityModel(id: ${_this.id}, en: ${_this.en}, filedUnder: ${_this.filedUnder}, whereEn: ${_this.whereEn}, lat: ${_this.lat}, lon: ${_this.lon}, es: ${_this.es}, whereEs: ${_this.whereEs})';
}


}

/// @nodoc
abstract mixin class $CityModelCopyWith<$Res>  {
  factory $CityModelCopyWith(CityModel value, $Res Function(CityModel) _then) = _$CityModelCopyWithImpl;
@useResult
$Res call({
 int id, String en,@JsonKey(name: 'in') String filedUnder,@JsonKey(name: 'where_en') String whereEn, double lat, double lon, String? es,@JsonKey(name: 'where_es') String? whereEs
});




}
/// @nodoc
class _$CityModelCopyWithImpl<$Res>
    implements $CityModelCopyWith<$Res> {
  _$CityModelCopyWithImpl(this._self, this._then);

  final CityModel _self;
  final $Res Function(CityModel) _then;

/// Create a copy of CityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? en = null,Object? filedUnder = null,Object? whereEn = null,Object? lat = null,Object? lon = null,Object? es = freezed,Object? whereEs = freezed,}) {
  return _then(CityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,filedUnder: null == filedUnder ? _self.filedUnder : filedUnder // ignore: cast_nullable_to_non_nullable
as String,whereEn: null == whereEn ? _self.whereEn : whereEn // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,es: freezed == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String?,whereEs: freezed == whereEs ? _self.whereEs : whereEs // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CityModel].
extension CityModelPatterns on CityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CityModel value)  $default,){
final _that = this;
switch (_that) {
case _CityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CityModel value)?  $default,){
final _that = this;
switch (_that) {
case _CityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String en, @JsonKey(name: 'in')  String filedUnder, @JsonKey(name: 'where_en')  String whereEn,  double lat,  double lon,  String? es, @JsonKey(name: 'where_es')  String? whereEs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CityModel() when $default != null:
return $default(_that.id,_that.en,_that.filedUnder,_that.whereEn,_that.lat,_that.lon,_that.es,_that.whereEs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String en, @JsonKey(name: 'in')  String filedUnder, @JsonKey(name: 'where_en')  String whereEn,  double lat,  double lon,  String? es, @JsonKey(name: 'where_es')  String? whereEs)  $default,) {final _that = this;
switch (_that) {
case _CityModel():
return $default(_that.id,_that.en,_that.filedUnder,_that.whereEn,_that.lat,_that.lon,_that.es,_that.whereEs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String en, @JsonKey(name: 'in')  String filedUnder, @JsonKey(name: 'where_en')  String whereEn,  double lat,  double lon,  String? es, @JsonKey(name: 'where_es')  String? whereEs)?  $default,) {final _that = this;
switch (_that) {
case _CityModel() when $default != null:
return $default(_that.id,_that.en,_that.filedUnder,_that.whereEn,_that.lat,_that.lon,_that.es,_that.whereEs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CityModel extends CityModel {
  const _CityModel({required this.id, required this.en, @JsonKey(name: 'in') required this.filedUnder, @JsonKey(name: 'where_en') required this.whereEn, required this.lat, required this.lon, this.es, @JsonKey(name: 'where_es') this.whereEs}): super._();
  factory _CityModel.fromJson(Map<String, dynamic> json) => _$CityModelFromJson(json);

@override final  int id;
@override final  String en;
@override@JsonKey(name: 'in') final  String filedUnder;
@override@JsonKey(name: 'where_en') final  String whereEn;
@override final  double lat;
@override final  double lon;
@override final  String? es;
@override@JsonKey(name: 'where_es') final  String? whereEs;

/// Create a copy of CityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CityModelCopyWith<_CityModel> get copyWith => __$CityModelCopyWithImpl<_CityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CityModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.en, en) || other.en == en)&&(identical(other.filedUnder, filedUnder) || other.filedUnder == filedUnder)&&(identical(other.whereEn, whereEn) || other.whereEn == whereEn)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.es, es) || other.es == es)&&(identical(other.whereEs, whereEs) || other.whereEs == whereEs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,en,filedUnder,whereEn,lat,lon,es,whereEs);
}

@override
String toString() {
    return 'CityModel(id: $id, en: $en, filedUnder: $filedUnder, whereEn: $whereEn, lat: $lat, lon: $lon, es: $es, whereEs: $whereEs)';
}


}

/// @nodoc
abstract mixin class _$CityModelCopyWith<$Res> implements $CityModelCopyWith<$Res> {
  factory _$CityModelCopyWith(_CityModel value, $Res Function(_CityModel) _then) = __$CityModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String en,@JsonKey(name: 'in') String filedUnder,@JsonKey(name: 'where_en') String whereEn, double lat, double lon, String? es,@JsonKey(name: 'where_es') String? whereEs
});




}
/// @nodoc
class __$CityModelCopyWithImpl<$Res>
    implements _$CityModelCopyWith<$Res> {
  __$CityModelCopyWithImpl(this._self, this._then);

  final _CityModel _self;
  final $Res Function(_CityModel) _then;

/// Create a copy of CityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? en = null,Object? filedUnder = null,Object? whereEn = null,Object? lat = null,Object? lon = null,Object? es = freezed,Object? whereEs = freezed,}) {
  return _then(_CityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,filedUnder: null == filedUnder ? _self.filedUnder : filedUnder // ignore: cast_nullable_to_non_nullable
as String,whereEn: null == whereEn ? _self.whereEn : whereEn // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,es: freezed == es ? _self.es : es // ignore: cast_nullable_to_non_nullable
as String?,whereEs: freezed == whereEs ? _self.whereEs : whereEs // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
