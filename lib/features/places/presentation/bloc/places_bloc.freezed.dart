// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'places_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlacesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlacesEvent()';
}


}

/// @nodoc
class $PlacesEventCopyWith<$Res>  {
$PlacesEventCopyWith(PlacesEvent _, $Res Function(PlacesEvent) __);
}


/// Adds pattern-matching-related methods to [PlacesEvent].
extension PlacesEventPatterns on PlacesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlacesStarted value)?  started,TResult Function( PlacesViewChanged value)?  viewChanged,TResult Function( PlacesRetried value)?  retried,TResult Function( PlacesMarked value)?  marked,TResult Function( PlacesCleared value)?  cleared,TResult Function( PlacesLogChanged value)?  logChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlacesStarted() when started != null:
return started(_that);case PlacesViewChanged() when viewChanged != null:
return viewChanged(_that);case PlacesRetried() when retried != null:
return retried(_that);case PlacesMarked() when marked != null:
return marked(_that);case PlacesCleared() when cleared != null:
return cleared(_that);case PlacesLogChanged() when logChanged != null:
return logChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlacesStarted value)  started,required TResult Function( PlacesViewChanged value)  viewChanged,required TResult Function( PlacesRetried value)  retried,required TResult Function( PlacesMarked value)  marked,required TResult Function( PlacesCleared value)  cleared,required TResult Function( PlacesLogChanged value)  logChanged,}){
final _that = this;
switch (_that) {
case PlacesStarted():
return started(_that);case PlacesViewChanged():
return viewChanged(_that);case PlacesRetried():
return retried(_that);case PlacesMarked():
return marked(_that);case PlacesCleared():
return cleared(_that);case PlacesLogChanged():
return logChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlacesStarted value)?  started,TResult? Function( PlacesViewChanged value)?  viewChanged,TResult? Function( PlacesRetried value)?  retried,TResult? Function( PlacesMarked value)?  marked,TResult? Function( PlacesCleared value)?  cleared,TResult? Function( PlacesLogChanged value)?  logChanged,}){
final _that = this;
switch (_that) {
case PlacesStarted() when started != null:
return started(_that);case PlacesViewChanged() when viewChanged != null:
return viewChanged(_that);case PlacesRetried() when retried != null:
return retried(_that);case PlacesMarked() when marked != null:
return marked(_that);case PlacesCleared() when cleared != null:
return cleared(_that);case PlacesLogChanged() when logChanged != null:
return logChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( MapView view)?  viewChanged,TResult Function()?  retried,TResult Function( PlaceRef place,  VisitLevel level)?  marked,TResult Function( PlaceRef place)?  cleared,TResult Function( PlaceLog log)?  logChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlacesStarted() when started != null:
return started();case PlacesViewChanged() when viewChanged != null:
return viewChanged(_that.view);case PlacesRetried() when retried != null:
return retried();case PlacesMarked() when marked != null:
return marked(_that.place,_that.level);case PlacesCleared() when cleared != null:
return cleared(_that.place);case PlacesLogChanged() when logChanged != null:
return logChanged(_that.log);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( MapView view)  viewChanged,required TResult Function()  retried,required TResult Function( PlaceRef place,  VisitLevel level)  marked,required TResult Function( PlaceRef place)  cleared,required TResult Function( PlaceLog log)  logChanged,}) {final _that = this;
switch (_that) {
case PlacesStarted():
return started();case PlacesViewChanged():
return viewChanged(_that.view);case PlacesRetried():
return retried();case PlacesMarked():
return marked(_that.place,_that.level);case PlacesCleared():
return cleared(_that.place);case PlacesLogChanged():
return logChanged(_that.log);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( MapView view)?  viewChanged,TResult? Function()?  retried,TResult? Function( PlaceRef place,  VisitLevel level)?  marked,TResult? Function( PlaceRef place)?  cleared,TResult? Function( PlaceLog log)?  logChanged,}) {final _that = this;
switch (_that) {
case PlacesStarted() when started != null:
return started();case PlacesViewChanged() when viewChanged != null:
return viewChanged(_that.view);case PlacesRetried() when retried != null:
return retried();case PlacesMarked() when marked != null:
return marked(_that.place,_that.level);case PlacesCleared() when cleared != null:
return cleared(_that.place);case PlacesLogChanged() when logChanged != null:
return logChanged(_that.log);case _:
  return null;

}
}

}

/// @nodoc


class PlacesStarted implements PlacesEvent {
  const PlacesStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlacesEvent.started()';
}


}




/// @nodoc


class PlacesViewChanged implements PlacesEvent {
  const PlacesViewChanged(this.view);
  

 final  MapView view;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesViewChangedCopyWith<PlacesViewChanged> get copyWith => _$PlacesViewChangedCopyWithImpl<PlacesViewChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesViewChanged&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view);
}

@override
String toString() {
    return 'PlacesEvent.viewChanged(view: $view)';
}


}

/// @nodoc
abstract mixin class $PlacesViewChangedCopyWith<$Res> implements $PlacesEventCopyWith<$Res> {
  factory $PlacesViewChangedCopyWith(PlacesViewChanged value, $Res Function(PlacesViewChanged) _then) = _$PlacesViewChangedCopyWithImpl;
@useResult
$Res call({
 MapView view
});




}
/// @nodoc
class _$PlacesViewChangedCopyWithImpl<$Res>
    implements $PlacesViewChangedCopyWith<$Res> {
  _$PlacesViewChangedCopyWithImpl(this._self, this._then);

  final PlacesViewChanged _self;
  final $Res Function(PlacesViewChanged) _then;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(PlacesViewChanged(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,
  ));
}


}

/// @nodoc


class PlacesRetried implements PlacesEvent {
  const PlacesRetried();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlacesEvent.retried()';
}


}




/// @nodoc


class PlacesMarked implements PlacesEvent {
  const PlacesMarked(this.place, this.level);
  

 final  PlaceRef place;
 final  VisitLevel level;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesMarkedCopyWith<PlacesMarked> get copyWith => _$PlacesMarkedCopyWithImpl<PlacesMarked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesMarked&&(identical(other.place, place) || other.place == place)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,level);
}

@override
String toString() {
    return 'PlacesEvent.marked(place: $place, level: $level)';
}


}

/// @nodoc
abstract mixin class $PlacesMarkedCopyWith<$Res> implements $PlacesEventCopyWith<$Res> {
  factory $PlacesMarkedCopyWith(PlacesMarked value, $Res Function(PlacesMarked) _then) = _$PlacesMarkedCopyWithImpl;
@useResult
$Res call({
 PlaceRef place, VisitLevel level
});


$PlaceRefCopyWith<$Res> get place;

}
/// @nodoc
class _$PlacesMarkedCopyWithImpl<$Res>
    implements $PlacesMarkedCopyWith<$Res> {
  _$PlacesMarkedCopyWithImpl(this._self, this._then);

  final PlacesMarked _self;
  final $Res Function(PlacesMarked) _then;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? place = null,Object? level = null,}) {
  return _then(PlacesMarked(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,
  ));
}

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

/// @nodoc


class PlacesCleared implements PlacesEvent {
  const PlacesCleared(this.place);
  

 final  PlaceRef place;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesClearedCopyWith<PlacesCleared> get copyWith => _$PlacesClearedCopyWithImpl<PlacesCleared>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesCleared&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place);
}

@override
String toString() {
    return 'PlacesEvent.cleared(place: $place)';
}


}

/// @nodoc
abstract mixin class $PlacesClearedCopyWith<$Res> implements $PlacesEventCopyWith<$Res> {
  factory $PlacesClearedCopyWith(PlacesCleared value, $Res Function(PlacesCleared) _then) = _$PlacesClearedCopyWithImpl;
@useResult
$Res call({
 PlaceRef place
});


$PlaceRefCopyWith<$Res> get place;

}
/// @nodoc
class _$PlacesClearedCopyWithImpl<$Res>
    implements $PlacesClearedCopyWith<$Res> {
  _$PlacesClearedCopyWithImpl(this._self, this._then);

  final PlacesCleared _self;
  final $Res Function(PlacesCleared) _then;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? place = null,}) {
  return _then(PlacesCleared(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,
  ));
}

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

/// @nodoc


class PlacesLogChanged implements PlacesEvent {
  const PlacesLogChanged(this.log);
  

 final  PlaceLog log;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesLogChangedCopyWith<PlacesLogChanged> get copyWith => _$PlacesLogChangedCopyWithImpl<PlacesLogChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesLogChanged&&(identical(other.log, log) || other.log == log));
}


@override
int get hashCode {
    return Object.hash(runtimeType,log);
}

@override
String toString() {
    return 'PlacesEvent.logChanged(log: $log)';
}


}

/// @nodoc
abstract mixin class $PlacesLogChangedCopyWith<$Res> implements $PlacesEventCopyWith<$Res> {
  factory $PlacesLogChangedCopyWith(PlacesLogChanged value, $Res Function(PlacesLogChanged) _then) = _$PlacesLogChangedCopyWithImpl;
@useResult
$Res call({
 PlaceLog log
});




}
/// @nodoc
class _$PlacesLogChangedCopyWithImpl<$Res>
    implements $PlacesLogChangedCopyWith<$Res> {
  _$PlacesLogChangedCopyWithImpl(this._self, this._then);

  final PlacesLogChanged _self;
  final $Res Function(PlacesLogChanged) _then;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? log = null,}) {
  return _then(PlacesLogChanged(
null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as PlaceLog,
  ));
}


}

/// @nodoc
mixin _$PlacesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlacesState()';
}


}

/// @nodoc
class $PlacesStateCopyWith<$Res>  {
$PlacesStateCopyWith(PlacesState _, $Res Function(PlacesState) __);
}


/// Adds pattern-matching-related methods to [PlacesState].
extension PlacesStatePatterns on PlacesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlacesInitial value)?  initial,TResult Function( PlacesLoading value)?  loading,TResult Function( PlacesLoaded value)?  loaded,TResult Function( PlacesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlacesInitial() when initial != null:
return initial(_that);case PlacesLoading() when loading != null:
return loading(_that);case PlacesLoaded() when loaded != null:
return loaded(_that);case PlacesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlacesInitial value)  initial,required TResult Function( PlacesLoading value)  loading,required TResult Function( PlacesLoaded value)  loaded,required TResult Function( PlacesError value)  error,}){
final _that = this;
switch (_that) {
case PlacesInitial():
return initial(_that);case PlacesLoading():
return loading(_that);case PlacesLoaded():
return loaded(_that);case PlacesError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlacesInitial value)?  initial,TResult? Function( PlacesLoading value)?  loading,TResult? Function( PlacesLoaded value)?  loaded,TResult? Function( PlacesError value)?  error,}){
final _that = this;
switch (_that) {
case PlacesInitial() when initial != null:
return initial(_that);case PlacesLoading() when loading != null:
return loading(_that);case PlacesLoaded() when loaded != null:
return loaded(_that);case PlacesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( MapView view)?  loading,TResult Function( MapView view,  PlaceMap map,  PlaceLog log,  Set<CountryCode> regionCountries,  Option<VisitFailure> saveFailure)?  loaded,TResult Function( MapView view,  PlacesLoadFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlacesInitial() when initial != null:
return initial();case PlacesLoading() when loading != null:
return loading(_that.view);case PlacesLoaded() when loaded != null:
return loaded(_that.view,_that.map,_that.log,_that.regionCountries,_that.saveFailure);case PlacesError() when error != null:
return error(_that.view,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( MapView view)  loading,required TResult Function( MapView view,  PlaceMap map,  PlaceLog log,  Set<CountryCode> regionCountries,  Option<VisitFailure> saveFailure)  loaded,required TResult Function( MapView view,  PlacesLoadFailure failure)  error,}) {final _that = this;
switch (_that) {
case PlacesInitial():
return initial();case PlacesLoading():
return loading(_that.view);case PlacesLoaded():
return loaded(_that.view,_that.map,_that.log,_that.regionCountries,_that.saveFailure);case PlacesError():
return error(_that.view,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( MapView view)?  loading,TResult? Function( MapView view,  PlaceMap map,  PlaceLog log,  Set<CountryCode> regionCountries,  Option<VisitFailure> saveFailure)?  loaded,TResult? Function( MapView view,  PlacesLoadFailure failure)?  error,}) {final _that = this;
switch (_that) {
case PlacesInitial() when initial != null:
return initial();case PlacesLoading() when loading != null:
return loading(_that.view);case PlacesLoaded() when loaded != null:
return loaded(_that.view,_that.map,_that.log,_that.regionCountries,_that.saveFailure);case PlacesError() when error != null:
return error(_that.view,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PlacesInitial implements PlacesState {
  const PlacesInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlacesState.initial()';
}


}




/// @nodoc


class PlacesLoading implements PlacesState {
  const PlacesLoading(this.view);
  

 final  MapView view;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesLoadingCopyWith<PlacesLoading> get copyWith => _$PlacesLoadingCopyWithImpl<PlacesLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesLoading&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view);
}

@override
String toString() {
    return 'PlacesState.loading(view: $view)';
}


}

/// @nodoc
abstract mixin class $PlacesLoadingCopyWith<$Res> implements $PlacesStateCopyWith<$Res> {
  factory $PlacesLoadingCopyWith(PlacesLoading value, $Res Function(PlacesLoading) _then) = _$PlacesLoadingCopyWithImpl;
@useResult
$Res call({
 MapView view
});




}
/// @nodoc
class _$PlacesLoadingCopyWithImpl<$Res>
    implements $PlacesLoadingCopyWith<$Res> {
  _$PlacesLoadingCopyWithImpl(this._self, this._then);

  final PlacesLoading _self;
  final $Res Function(PlacesLoading) _then;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(PlacesLoading(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,
  ));
}


}

/// @nodoc


class PlacesLoaded implements PlacesState {
  const PlacesLoaded({required this.view, required this.map, required this.log, required  Set<CountryCode> regionCountries, required this.saveFailure}): _regionCountries = regionCountries;
  

 final  MapView view;
 final  PlaceMap map;
 final  PlaceLog log;
 final  Set<CountryCode> _regionCountries;
 Set<CountryCode> get regionCountries {
  if (_regionCountries is EqualUnmodifiableSetView) return _regionCountries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_regionCountries);
}

 final  Option<VisitFailure> saveFailure;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesLoadedCopyWith<PlacesLoaded> get copyWith => _$PlacesLoadedCopyWithImpl<PlacesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesLoaded&&(identical(other.view, view) || other.view == view)&&(identical(other.map, map) || other.map == map)&&(identical(other.log, log) || other.log == log)&&const DeepCollectionEquality().equals(other.regionCountries, _regionCountries)&&(identical(other.saveFailure, saveFailure) || other.saveFailure == saveFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view,map,log,const DeepCollectionEquality().hash(_regionCountries),saveFailure);
}

@override
String toString() {
    return 'PlacesState.loaded(view: $view, map: $map, log: $log, regionCountries: $regionCountries, saveFailure: $saveFailure)';
}


}

/// @nodoc
abstract mixin class $PlacesLoadedCopyWith<$Res> implements $PlacesStateCopyWith<$Res> {
  factory $PlacesLoadedCopyWith(PlacesLoaded value, $Res Function(PlacesLoaded) _then) = _$PlacesLoadedCopyWithImpl;
@useResult
$Res call({
 MapView view, PlaceMap map, PlaceLog log, Set<CountryCode> regionCountries, Option<VisitFailure> saveFailure
});


$PlaceMapCopyWith<$Res> get map;

}
/// @nodoc
class _$PlacesLoadedCopyWithImpl<$Res>
    implements $PlacesLoadedCopyWith<$Res> {
  _$PlacesLoadedCopyWithImpl(this._self, this._then);

  final PlacesLoaded _self;
  final $Res Function(PlacesLoaded) _then;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,Object? map = null,Object? log = null,Object? regionCountries = null,Object? saveFailure = null,}) {
  return _then(PlacesLoaded(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as PlaceMap,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as PlaceLog,regionCountries: null == regionCountries ? _self._regionCountries : regionCountries // ignore: cast_nullable_to_non_nullable
as Set<CountryCode>,saveFailure: null == saveFailure ? _self.saveFailure : saveFailure // ignore: cast_nullable_to_non_nullable
as Option<VisitFailure>,
  ));
}

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceMapCopyWith<$Res> get map {
  
  return $PlaceMapCopyWith<$Res>(_self.map, (value) {
    return _then(_self.copyWith(map: value));
  });
}
}

/// @nodoc


class PlacesError implements PlacesState {
  const PlacesError(this.view, this.failure);
  

 final  MapView view;
 final  PlacesLoadFailure failure;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesErrorCopyWith<PlacesError> get copyWith => _$PlacesErrorCopyWithImpl<PlacesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesError&&(identical(other.view, view) || other.view == view)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view,failure);
}

@override
String toString() {
    return 'PlacesState.error(view: $view, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PlacesErrorCopyWith<$Res> implements $PlacesStateCopyWith<$Res> {
  factory $PlacesErrorCopyWith(PlacesError value, $Res Function(PlacesError) _then) = _$PlacesErrorCopyWithImpl;
@useResult
$Res call({
 MapView view, PlacesLoadFailure failure
});


$PlacesLoadFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PlacesErrorCopyWithImpl<$Res>
    implements $PlacesErrorCopyWith<$Res> {
  _$PlacesErrorCopyWithImpl(this._self, this._then);

  final PlacesError _self;
  final $Res Function(PlacesError) _then;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,Object? failure = null,}) {
  return _then(PlacesError(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PlacesLoadFailure,
  ));
}

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesLoadFailureCopyWith<$Res> get failure {
  
  return $PlacesLoadFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$PlacesLoadFailure {

 Object get failure;



@override
bool operator ==(Object other) {
  final _this = this as PlacesLoadFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesLoadFailure&&const DeepCollectionEquality().equals(other.failure, _this.failure));
}


@override
int get hashCode {
  final _this = this as PlacesLoadFailure;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.failure));
}

@override
String toString() {
  final _this = this as PlacesLoadFailure;
  return 'PlacesLoadFailure(failure: ${_this.failure})';
}


}

/// @nodoc
class $PlacesLoadFailureCopyWith<$Res>  {
$PlacesLoadFailureCopyWith(PlacesLoadFailure _, $Res Function(PlacesLoadFailure) __);
}


/// Adds pattern-matching-related methods to [PlacesLoadFailure].
extension PlacesLoadFailurePatterns on PlacesLoadFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlacesMapLoadFailure value)?  map,TResult Function( PlacesVisitsLoadFailure value)?  visits,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlacesMapLoadFailure() when map != null:
return map(_that);case PlacesVisitsLoadFailure() when visits != null:
return visits(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlacesMapLoadFailure value)  map,required TResult Function( PlacesVisitsLoadFailure value)  visits,}){
final _that = this;
switch (_that) {
case PlacesMapLoadFailure():
return map(_that);case PlacesVisitsLoadFailure():
return visits(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlacesMapLoadFailure value)?  map,TResult? Function( PlacesVisitsLoadFailure value)?  visits,}){
final _that = this;
switch (_that) {
case PlacesMapLoadFailure() when map != null:
return map(_that);case PlacesVisitsLoadFailure() when visits != null:
return visits(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MapFailure failure)?  map,TResult Function( VisitFailure failure)?  visits,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlacesMapLoadFailure() when map != null:
return map(_that.failure);case PlacesVisitsLoadFailure() when visits != null:
return visits(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MapFailure failure)  map,required TResult Function( VisitFailure failure)  visits,}) {final _that = this;
switch (_that) {
case PlacesMapLoadFailure():
return map(_that.failure);case PlacesVisitsLoadFailure():
return visits(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MapFailure failure)?  map,TResult? Function( VisitFailure failure)?  visits,}) {final _that = this;
switch (_that) {
case PlacesMapLoadFailure() when map != null:
return map(_that.failure);case PlacesVisitsLoadFailure() when visits != null:
return visits(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PlacesMapLoadFailure implements PlacesLoadFailure {
  const PlacesMapLoadFailure(this.failure);
  

@override final  MapFailure failure;

/// Create a copy of PlacesLoadFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesMapLoadFailureCopyWith<PlacesMapLoadFailure> get copyWith => _$PlacesMapLoadFailureCopyWithImpl<PlacesMapLoadFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesMapLoadFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PlacesLoadFailure.map(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PlacesMapLoadFailureCopyWith<$Res> implements $PlacesLoadFailureCopyWith<$Res> {
  factory $PlacesMapLoadFailureCopyWith(PlacesMapLoadFailure value, $Res Function(PlacesMapLoadFailure) _then) = _$PlacesMapLoadFailureCopyWithImpl;
@useResult
$Res call({
 MapFailure failure
});


$MapFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PlacesMapLoadFailureCopyWithImpl<$Res>
    implements $PlacesMapLoadFailureCopyWith<$Res> {
  _$PlacesMapLoadFailureCopyWithImpl(this._self, this._then);

  final PlacesMapLoadFailure _self;
  final $Res Function(PlacesMapLoadFailure) _then;

/// Create a copy of PlacesLoadFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PlacesMapLoadFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as MapFailure,
  ));
}

/// Create a copy of PlacesLoadFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapFailureCopyWith<$Res> get failure {
  
  return $MapFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class PlacesVisitsLoadFailure implements PlacesLoadFailure {
  const PlacesVisitsLoadFailure(this.failure);
  

@override final  VisitFailure failure;

/// Create a copy of PlacesLoadFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesVisitsLoadFailureCopyWith<PlacesVisitsLoadFailure> get copyWith => _$PlacesVisitsLoadFailureCopyWithImpl<PlacesVisitsLoadFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesVisitsLoadFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PlacesLoadFailure.visits(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PlacesVisitsLoadFailureCopyWith<$Res> implements $PlacesLoadFailureCopyWith<$Res> {
  factory $PlacesVisitsLoadFailureCopyWith(PlacesVisitsLoadFailure value, $Res Function(PlacesVisitsLoadFailure) _then) = _$PlacesVisitsLoadFailureCopyWithImpl;
@useResult
$Res call({
 VisitFailure failure
});


$VisitFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PlacesVisitsLoadFailureCopyWithImpl<$Res>
    implements $PlacesVisitsLoadFailureCopyWith<$Res> {
  _$PlacesVisitsLoadFailureCopyWithImpl(this._self, this._then);

  final PlacesVisitsLoadFailure _self;
  final $Res Function(PlacesVisitsLoadFailure) _then;

/// Create a copy of PlacesLoadFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PlacesVisitsLoadFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisitFailure,
  ));
}

/// Create a copy of PlacesLoadFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VisitFailureCopyWith<$Res> get failure {
  
  return $VisitFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
