// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_ref.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaceRef {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceRef);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlaceRef()';
}


}

/// @nodoc
class $PlaceRefCopyWith<$Res>  {
$PlaceRefCopyWith(PlaceRef _, $Res Function(PlaceRef) __);
}


/// Adds pattern-matching-related methods to [PlaceRef].
extension PlaceRefPatterns on PlaceRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CountryPlace value)?  country,TResult Function( UsStatePlace value)?  usState,TResult Function( UsCountyPlace value)?  usCounty,TResult Function( RegionPlace value)?  region,TResult Function( CityPlace value)?  city,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CountryPlace() when country != null:
return country(_that);case UsStatePlace() when usState != null:
return usState(_that);case UsCountyPlace() when usCounty != null:
return usCounty(_that);case RegionPlace() when region != null:
return region(_that);case CityPlace() when city != null:
return city(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CountryPlace value)  country,required TResult Function( UsStatePlace value)  usState,required TResult Function( UsCountyPlace value)  usCounty,required TResult Function( RegionPlace value)  region,required TResult Function( CityPlace value)  city,}){
final _that = this;
switch (_that) {
case CountryPlace():
return country(_that);case UsStatePlace():
return usState(_that);case UsCountyPlace():
return usCounty(_that);case RegionPlace():
return region(_that);case CityPlace():
return city(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CountryPlace value)?  country,TResult? Function( UsStatePlace value)?  usState,TResult? Function( UsCountyPlace value)?  usCounty,TResult? Function( RegionPlace value)?  region,TResult? Function( CityPlace value)?  city,}){
final _that = this;
switch (_that) {
case CountryPlace() when country != null:
return country(_that);case UsStatePlace() when usState != null:
return usState(_that);case UsCountyPlace() when usCounty != null:
return usCounty(_that);case RegionPlace() when region != null:
return region(_that);case CityPlace() when city != null:
return city(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CountryCode code)?  country,TResult Function( UsStateFips fips)?  usState,TResult Function( UsCountyFips fips)?  usCounty,TResult Function( RegionCode code)?  region,TResult Function( CityId id,  CityParent area)?  city,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CountryPlace() when country != null:
return country(_that.code);case UsStatePlace() when usState != null:
return usState(_that.fips);case UsCountyPlace() when usCounty != null:
return usCounty(_that.fips);case RegionPlace() when region != null:
return region(_that.code);case CityPlace() when city != null:
return city(_that.id,_that.area);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CountryCode code)  country,required TResult Function( UsStateFips fips)  usState,required TResult Function( UsCountyFips fips)  usCounty,required TResult Function( RegionCode code)  region,required TResult Function( CityId id,  CityParent area)  city,}) {final _that = this;
switch (_that) {
case CountryPlace():
return country(_that.code);case UsStatePlace():
return usState(_that.fips);case UsCountyPlace():
return usCounty(_that.fips);case RegionPlace():
return region(_that.code);case CityPlace():
return city(_that.id,_that.area);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CountryCode code)?  country,TResult? Function( UsStateFips fips)?  usState,TResult? Function( UsCountyFips fips)?  usCounty,TResult? Function( RegionCode code)?  region,TResult? Function( CityId id,  CityParent area)?  city,}) {final _that = this;
switch (_that) {
case CountryPlace() when country != null:
return country(_that.code);case UsStatePlace() when usState != null:
return usState(_that.fips);case UsCountyPlace() when usCounty != null:
return usCounty(_that.fips);case RegionPlace() when region != null:
return region(_that.code);case CityPlace() when city != null:
return city(_that.id,_that.area);case _:
  return null;

}
}

}

/// @nodoc


class CountryPlace extends PlaceRef {
  const CountryPlace(this.code): super._();
  

 final  CountryCode code;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryPlaceCopyWith<CountryPlace> get copyWith => _$CountryPlaceCopyWithImpl<CountryPlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryPlace&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'PlaceRef.country(code: $code)';
}


}

/// @nodoc
abstract mixin class $CountryPlaceCopyWith<$Res> implements $PlaceRefCopyWith<$Res> {
  factory $CountryPlaceCopyWith(CountryPlace value, $Res Function(CountryPlace) _then) = _$CountryPlaceCopyWithImpl;
@useResult
$Res call({
 CountryCode code
});




}
/// @nodoc
class _$CountryPlaceCopyWithImpl<$Res>
    implements $CountryPlaceCopyWith<$Res> {
  _$CountryPlaceCopyWithImpl(this._self, this._then);

  final CountryPlace _self;
  final $Res Function(CountryPlace) _then;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(CountryPlace(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as CountryCode,
  ));
}


}

/// @nodoc


class UsStatePlace extends PlaceRef {
  const UsStatePlace(this.fips): super._();
  

 final  UsStateFips fips;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsStatePlaceCopyWith<UsStatePlace> get copyWith => _$UsStatePlaceCopyWithImpl<UsStatePlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsStatePlace&&(identical(other.fips, fips) || other.fips == fips));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fips);
}

@override
String toString() {
    return 'PlaceRef.usState(fips: $fips)';
}


}

/// @nodoc
abstract mixin class $UsStatePlaceCopyWith<$Res> implements $PlaceRefCopyWith<$Res> {
  factory $UsStatePlaceCopyWith(UsStatePlace value, $Res Function(UsStatePlace) _then) = _$UsStatePlaceCopyWithImpl;
@useResult
$Res call({
 UsStateFips fips
});




}
/// @nodoc
class _$UsStatePlaceCopyWithImpl<$Res>
    implements $UsStatePlaceCopyWith<$Res> {
  _$UsStatePlaceCopyWithImpl(this._self, this._then);

  final UsStatePlace _self;
  final $Res Function(UsStatePlace) _then;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fips = null,}) {
  return _then(UsStatePlace(
null == fips ? _self.fips : fips // ignore: cast_nullable_to_non_nullable
as UsStateFips,
  ));
}


}

/// @nodoc


class UsCountyPlace extends PlaceRef {
  const UsCountyPlace(this.fips): super._();
  

 final  UsCountyFips fips;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsCountyPlaceCopyWith<UsCountyPlace> get copyWith => _$UsCountyPlaceCopyWithImpl<UsCountyPlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsCountyPlace&&(identical(other.fips, fips) || other.fips == fips));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fips);
}

@override
String toString() {
    return 'PlaceRef.usCounty(fips: $fips)';
}


}

/// @nodoc
abstract mixin class $UsCountyPlaceCopyWith<$Res> implements $PlaceRefCopyWith<$Res> {
  factory $UsCountyPlaceCopyWith(UsCountyPlace value, $Res Function(UsCountyPlace) _then) = _$UsCountyPlaceCopyWithImpl;
@useResult
$Res call({
 UsCountyFips fips
});




}
/// @nodoc
class _$UsCountyPlaceCopyWithImpl<$Res>
    implements $UsCountyPlaceCopyWith<$Res> {
  _$UsCountyPlaceCopyWithImpl(this._self, this._then);

  final UsCountyPlace _self;
  final $Res Function(UsCountyPlace) _then;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fips = null,}) {
  return _then(UsCountyPlace(
null == fips ? _self.fips : fips // ignore: cast_nullable_to_non_nullable
as UsCountyFips,
  ));
}


}

/// @nodoc


class RegionPlace extends PlaceRef {
  const RegionPlace(this.code): super._();
  

 final  RegionCode code;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegionPlaceCopyWith<RegionPlace> get copyWith => _$RegionPlaceCopyWithImpl<RegionPlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionPlace&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'PlaceRef.region(code: $code)';
}


}

/// @nodoc
abstract mixin class $RegionPlaceCopyWith<$Res> implements $PlaceRefCopyWith<$Res> {
  factory $RegionPlaceCopyWith(RegionPlace value, $Res Function(RegionPlace) _then) = _$RegionPlaceCopyWithImpl;
@useResult
$Res call({
 RegionCode code
});




}
/// @nodoc
class _$RegionPlaceCopyWithImpl<$Res>
    implements $RegionPlaceCopyWith<$Res> {
  _$RegionPlaceCopyWithImpl(this._self, this._then);

  final RegionPlace _self;
  final $Res Function(RegionPlace) _then;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(RegionPlace(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as RegionCode,
  ));
}


}

/// @nodoc


class CityPlace extends PlaceRef {
  const CityPlace(this.id, this.area): super._();
  

 final  CityId id;
 final  CityParent area;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityPlaceCopyWith<CityPlace> get copyWith => _$CityPlaceCopyWithImpl<CityPlace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CityPlace&&(identical(other.id, id) || other.id == id)&&(identical(other.area, area) || other.area == area));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,area);
}

@override
String toString() {
    return 'PlaceRef.city(id: $id, area: $area)';
}


}

/// @nodoc
abstract mixin class $CityPlaceCopyWith<$Res> implements $PlaceRefCopyWith<$Res> {
  factory $CityPlaceCopyWith(CityPlace value, $Res Function(CityPlace) _then) = _$CityPlaceCopyWithImpl;
@useResult
$Res call({
 CityId id, CityParent area
});


$CityParentCopyWith<$Res> get area;

}
/// @nodoc
class _$CityPlaceCopyWithImpl<$Res>
    implements $CityPlaceCopyWith<$Res> {
  _$CityPlaceCopyWithImpl(this._self, this._then);

  final CityPlace _self;
  final $Res Function(CityPlace) _then;

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? area = null,}) {
  return _then(CityPlace(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CityId,null == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as CityParent,
  ));
}

/// Create a copy of PlaceRef
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CityParentCopyWith<$Res> get area {
  
  return $CityParentCopyWith<$Res>(_self.area, (value) {
    return _then(_self.copyWith(area: value));
  });
}
}

/// @nodoc
mixin _$CityParent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CityParent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CityParent()';
}


}

/// @nodoc
class $CityParentCopyWith<$Res>  {
$CityParentCopyWith(CityParent _, $Res Function(CityParent) __);
}


/// Adds pattern-matching-related methods to [CityParent].
extension CityParentPatterns on CityParent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CityInUsCounty value)?  usCounty,TResult Function( CityInRegion value)?  region,TResult Function( CityInCountry value)?  country,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CityInUsCounty() when usCounty != null:
return usCounty(_that);case CityInRegion() when region != null:
return region(_that);case CityInCountry() when country != null:
return country(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CityInUsCounty value)  usCounty,required TResult Function( CityInRegion value)  region,required TResult Function( CityInCountry value)  country,}){
final _that = this;
switch (_that) {
case CityInUsCounty():
return usCounty(_that);case CityInRegion():
return region(_that);case CityInCountry():
return country(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CityInUsCounty value)?  usCounty,TResult? Function( CityInRegion value)?  region,TResult? Function( CityInCountry value)?  country,}){
final _that = this;
switch (_that) {
case CityInUsCounty() when usCounty != null:
return usCounty(_that);case CityInRegion() when region != null:
return region(_that);case CityInCountry() when country != null:
return country(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UsCountyFips fips)?  usCounty,TResult Function( RegionCode code)?  region,TResult Function( CountryCode code)?  country,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CityInUsCounty() when usCounty != null:
return usCounty(_that.fips);case CityInRegion() when region != null:
return region(_that.code);case CityInCountry() when country != null:
return country(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UsCountyFips fips)  usCounty,required TResult Function( RegionCode code)  region,required TResult Function( CountryCode code)  country,}) {final _that = this;
switch (_that) {
case CityInUsCounty():
return usCounty(_that.fips);case CityInRegion():
return region(_that.code);case CityInCountry():
return country(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UsCountyFips fips)?  usCounty,TResult? Function( RegionCode code)?  region,TResult? Function( CountryCode code)?  country,}) {final _that = this;
switch (_that) {
case CityInUsCounty() when usCounty != null:
return usCounty(_that.fips);case CityInRegion() when region != null:
return region(_that.code);case CityInCountry() when country != null:
return country(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class CityInUsCounty extends CityParent {
  const CityInUsCounty(this.fips): super._();
  

 final  UsCountyFips fips;

/// Create a copy of CityParent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityInUsCountyCopyWith<CityInUsCounty> get copyWith => _$CityInUsCountyCopyWithImpl<CityInUsCounty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CityInUsCounty&&(identical(other.fips, fips) || other.fips == fips));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fips);
}

@override
String toString() {
    return 'CityParent.usCounty(fips: $fips)';
}


}

/// @nodoc
abstract mixin class $CityInUsCountyCopyWith<$Res> implements $CityParentCopyWith<$Res> {
  factory $CityInUsCountyCopyWith(CityInUsCounty value, $Res Function(CityInUsCounty) _then) = _$CityInUsCountyCopyWithImpl;
@useResult
$Res call({
 UsCountyFips fips
});




}
/// @nodoc
class _$CityInUsCountyCopyWithImpl<$Res>
    implements $CityInUsCountyCopyWith<$Res> {
  _$CityInUsCountyCopyWithImpl(this._self, this._then);

  final CityInUsCounty _self;
  final $Res Function(CityInUsCounty) _then;

/// Create a copy of CityParent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fips = null,}) {
  return _then(CityInUsCounty(
null == fips ? _self.fips : fips // ignore: cast_nullable_to_non_nullable
as UsCountyFips,
  ));
}


}

/// @nodoc


class CityInRegion extends CityParent {
  const CityInRegion(this.code): super._();
  

 final  RegionCode code;

/// Create a copy of CityParent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityInRegionCopyWith<CityInRegion> get copyWith => _$CityInRegionCopyWithImpl<CityInRegion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CityInRegion&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'CityParent.region(code: $code)';
}


}

/// @nodoc
abstract mixin class $CityInRegionCopyWith<$Res> implements $CityParentCopyWith<$Res> {
  factory $CityInRegionCopyWith(CityInRegion value, $Res Function(CityInRegion) _then) = _$CityInRegionCopyWithImpl;
@useResult
$Res call({
 RegionCode code
});




}
/// @nodoc
class _$CityInRegionCopyWithImpl<$Res>
    implements $CityInRegionCopyWith<$Res> {
  _$CityInRegionCopyWithImpl(this._self, this._then);

  final CityInRegion _self;
  final $Res Function(CityInRegion) _then;

/// Create a copy of CityParent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(CityInRegion(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as RegionCode,
  ));
}


}

/// @nodoc


class CityInCountry extends CityParent {
  const CityInCountry(this.code): super._();
  

 final  CountryCode code;

/// Create a copy of CityParent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CityInCountryCopyWith<CityInCountry> get copyWith => _$CityInCountryCopyWithImpl<CityInCountry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CityInCountry&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'CityParent.country(code: $code)';
}


}

/// @nodoc
abstract mixin class $CityInCountryCopyWith<$Res> implements $CityParentCopyWith<$Res> {
  factory $CityInCountryCopyWith(CityInCountry value, $Res Function(CityInCountry) _then) = _$CityInCountryCopyWithImpl;
@useResult
$Res call({
 CountryCode code
});




}
/// @nodoc
class _$CityInCountryCopyWithImpl<$Res>
    implements $CityInCountryCopyWith<$Res> {
  _$CityInCountryCopyWithImpl(this._self, this._then);

  final CityInCountry _self;
  final $Res Function(CityInCountry) _then;

/// Create a copy of CityParent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(CityInCountry(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as CountryCode,
  ));
}


}

// dart format on
