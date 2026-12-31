// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_view.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MapView {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MapView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapView()';
}


}




/// Adds pattern-matching-related methods to [MapView].
extension MapViewPatterns on MapView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WorldView value)?  worldMap,TResult Function( UsStatesView value)?  usStatesMap,TResult Function( UsCountiesView value)?  usCountiesMap,TResult Function( CitiesView value)?  citiesList,TResult Function( RegionsView value)?  regions,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WorldView() when worldMap != null:
return worldMap(_that);case UsStatesView() when usStatesMap != null:
return usStatesMap(_that);case UsCountiesView() when usCountiesMap != null:
return usCountiesMap(_that);case CitiesView() when citiesList != null:
return citiesList(_that);case RegionsView() when regions != null:
return regions(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WorldView value)  worldMap,required TResult Function( UsStatesView value)  usStatesMap,required TResult Function( UsCountiesView value)  usCountiesMap,required TResult Function( CitiesView value)  citiesList,required TResult Function( RegionsView value)  regions,}){
final _that = this;
switch (_that) {
case WorldView():
return worldMap(_that);case UsStatesView():
return usStatesMap(_that);case UsCountiesView():
return usCountiesMap(_that);case CitiesView():
return citiesList(_that);case RegionsView():
return regions(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WorldView value)?  worldMap,TResult? Function( UsStatesView value)?  usStatesMap,TResult? Function( UsCountiesView value)?  usCountiesMap,TResult? Function( CitiesView value)?  citiesList,TResult? Function( RegionsView value)?  regions,}){
final _that = this;
switch (_that) {
case WorldView() when worldMap != null:
return worldMap(_that);case UsStatesView() when usStatesMap != null:
return usStatesMap(_that);case UsCountiesView() when usCountiesMap != null:
return usCountiesMap(_that);case CitiesView() when citiesList != null:
return citiesList(_that);case RegionsView() when regions != null:
return regions(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  worldMap,TResult Function()?  usStatesMap,TResult Function()?  usCountiesMap,TResult Function()?  citiesList,TResult Function( CountryCode country,  PlaceName countryName)?  regions,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WorldView() when worldMap != null:
return worldMap();case UsStatesView() when usStatesMap != null:
return usStatesMap();case UsCountiesView() when usCountiesMap != null:
return usCountiesMap();case CitiesView() when citiesList != null:
return citiesList();case RegionsView() when regions != null:
return regions(_that.country,_that.countryName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  worldMap,required TResult Function()  usStatesMap,required TResult Function()  usCountiesMap,required TResult Function()  citiesList,required TResult Function( CountryCode country,  PlaceName countryName)  regions,}) {final _that = this;
switch (_that) {
case WorldView():
return worldMap();case UsStatesView():
return usStatesMap();case UsCountiesView():
return usCountiesMap();case CitiesView():
return citiesList();case RegionsView():
return regions(_that.country,_that.countryName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  worldMap,TResult? Function()?  usStatesMap,TResult? Function()?  usCountiesMap,TResult? Function()?  citiesList,TResult? Function( CountryCode country,  PlaceName countryName)?  regions,}) {final _that = this;
switch (_that) {
case WorldView() when worldMap != null:
return worldMap();case UsStatesView() when usStatesMap != null:
return usStatesMap();case UsCountiesView() when usCountiesMap != null:
return usCountiesMap();case CitiesView() when citiesList != null:
return citiesList();case RegionsView() when regions != null:
return regions(_that.country,_that.countryName);case _:
  return null;

}
}

}

/// @nodoc


class WorldView extends MapView {
  const WorldView(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WorldView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapView.worldMap()';
}


}




/// @nodoc


class UsStatesView extends MapView {
  const UsStatesView(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsStatesView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapView.usStatesMap()';
}


}




/// @nodoc


class UsCountiesView extends MapView {
  const UsCountiesView(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsCountiesView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapView.usCountiesMap()';
}


}




/// @nodoc


class CitiesView extends MapView {
  const CitiesView(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CitiesView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MapView.citiesList()';
}


}




/// @nodoc


class RegionsView extends MapView {
  const RegionsView(this.country, this.countryName): super._();
  

 final  CountryCode country;
 final  PlaceName countryName;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegionsView&&(identical(other.country, country) || other.country == country)&&(identical(other.countryName, countryName) || other.countryName == countryName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country,countryName);
}

@override
String toString() {
    return 'MapView.regions(country: $country, countryName: $countryName)';
}


}




// dart format on
