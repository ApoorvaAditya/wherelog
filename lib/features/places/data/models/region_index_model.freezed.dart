// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'region_index_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegionIndexModel {

 List<String> get countries;
/// Create a copy of RegionIndexModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegionIndexModelCopyWith<RegionIndexModel> get copyWith => _$RegionIndexModelCopyWithImpl<RegionIndexModel>(this as RegionIndexModel, _$identity);

  /// Serializes this RegionIndexModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RegionIndexModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionIndexModel&&const DeepCollectionEquality().equals(other.countries, _this.countries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RegionIndexModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.countries));
}

@override
String toString() {
  final _this = this as RegionIndexModel;
  return 'RegionIndexModel(countries: ${_this.countries})';
}


}

/// @nodoc
abstract mixin class $RegionIndexModelCopyWith<$Res>  {
  factory $RegionIndexModelCopyWith(RegionIndexModel value, $Res Function(RegionIndexModel) _then) = _$RegionIndexModelCopyWithImpl;
@useResult
$Res call({
 List<String> countries
});




}
/// @nodoc
class _$RegionIndexModelCopyWithImpl<$Res>
    implements $RegionIndexModelCopyWith<$Res> {
  _$RegionIndexModelCopyWithImpl(this._self, this._then);

  final RegionIndexModel _self;
  final $Res Function(RegionIndexModel) _then;

/// Create a copy of RegionIndexModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countries = null,}) {
  return _then(RegionIndexModel(
countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RegionIndexModel].
extension RegionIndexModelPatterns on RegionIndexModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegionIndexModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegionIndexModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegionIndexModel value)  $default,){
final _that = this;
switch (_that) {
case _RegionIndexModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegionIndexModel value)?  $default,){
final _that = this;
switch (_that) {
case _RegionIndexModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> countries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegionIndexModel() when $default != null:
return $default(_that.countries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> countries)  $default,) {final _that = this;
switch (_that) {
case _RegionIndexModel():
return $default(_that.countries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> countries)?  $default,) {final _that = this;
switch (_that) {
case _RegionIndexModel() when $default != null:
return $default(_that.countries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegionIndexModel extends RegionIndexModel {
  const _RegionIndexModel({required  List<String> countries}): _countries = countries,super._();
  factory _RegionIndexModel.fromJson(Map<String, dynamic> json) => _$RegionIndexModelFromJson(json);

 final  List<String> _countries;
@override List<String> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}


/// Create a copy of RegionIndexModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegionIndexModelCopyWith<_RegionIndexModel> get copyWith => __$RegionIndexModelCopyWithImpl<_RegionIndexModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegionIndexModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegionIndexModel&&const DeepCollectionEquality().equals(other.countries, _countries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_countries));
}

@override
String toString() {
    return 'RegionIndexModel(countries: $countries)';
}


}

/// @nodoc
abstract mixin class _$RegionIndexModelCopyWith<$Res> implements $RegionIndexModelCopyWith<$Res> {
  factory _$RegionIndexModelCopyWith(_RegionIndexModel value, $Res Function(_RegionIndexModel) _then) = __$RegionIndexModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> countries
});




}
/// @nodoc
class __$RegionIndexModelCopyWithImpl<$Res>
    implements _$RegionIndexModelCopyWith<$Res> {
  __$RegionIndexModelCopyWithImpl(this._self, this._then);

  final _RegionIndexModel _self;
  final $Res Function(_RegionIndexModel) _then;

/// Create a copy of RegionIndexModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countries = null,}) {
  return _then(_RegionIndexModel(
countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
