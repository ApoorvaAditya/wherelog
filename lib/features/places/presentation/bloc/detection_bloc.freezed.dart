// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detection_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DetectionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetectionEvent()';
}


}

/// @nodoc
class $DetectionEventCopyWith<$Res>  {
$DetectionEventCopyWith(DetectionEvent _, $Res Function(DetectionEvent) __);
}


/// Adds pattern-matching-related methods to [DetectionEvent].
extension DetectionEventPatterns on DetectionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DetectionStarted value)?  started,TResult Function( DetectionTurnedOn value)?  turnedOn,TResult Function( DetectionTurnedOff value)?  turnedOff,TResult Function( DetectionConfirmed value)?  confirmed,TResult Function( DetectionDismissed value)?  dismissed,TResult Function( DetectionWatched value)?  watched,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DetectionStarted() when started != null:
return started(_that);case DetectionTurnedOn() when turnedOn != null:
return turnedOn(_that);case DetectionTurnedOff() when turnedOff != null:
return turnedOff(_that);case DetectionConfirmed() when confirmed != null:
return confirmed(_that);case DetectionDismissed() when dismissed != null:
return dismissed(_that);case DetectionWatched() when watched != null:
return watched(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DetectionStarted value)  started,required TResult Function( DetectionTurnedOn value)  turnedOn,required TResult Function( DetectionTurnedOff value)  turnedOff,required TResult Function( DetectionConfirmed value)  confirmed,required TResult Function( DetectionDismissed value)  dismissed,required TResult Function( DetectionWatched value)  watched,}){
final _that = this;
switch (_that) {
case DetectionStarted():
return started(_that);case DetectionTurnedOn():
return turnedOn(_that);case DetectionTurnedOff():
return turnedOff(_that);case DetectionConfirmed():
return confirmed(_that);case DetectionDismissed():
return dismissed(_that);case DetectionWatched():
return watched(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DetectionStarted value)?  started,TResult? Function( DetectionTurnedOn value)?  turnedOn,TResult? Function( DetectionTurnedOff value)?  turnedOff,TResult? Function( DetectionConfirmed value)?  confirmed,TResult? Function( DetectionDismissed value)?  dismissed,TResult? Function( DetectionWatched value)?  watched,}){
final _that = this;
switch (_that) {
case DetectionStarted() when started != null:
return started(_that);case DetectionTurnedOn() when turnedOn != null:
return turnedOn(_that);case DetectionTurnedOff() when turnedOff != null:
return turnedOff(_that);case DetectionConfirmed() when confirmed != null:
return confirmed(_that);case DetectionDismissed() when dismissed != null:
return dismissed(_that);case DetectionWatched() when watched != null:
return watched(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LocationNotice notice)?  started,TResult Function( LocationNotice notice)?  turnedOn,TResult Function()?  turnedOff,TResult Function( DetectedPlace place,  VisitLevel level)?  confirmed,TResult Function( DetectedPlace place)?  dismissed,TResult Function( Option<LocationNotice> notice)?  watched,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DetectionStarted() when started != null:
return started(_that.notice);case DetectionTurnedOn() when turnedOn != null:
return turnedOn(_that.notice);case DetectionTurnedOff() when turnedOff != null:
return turnedOff();case DetectionConfirmed() when confirmed != null:
return confirmed(_that.place,_that.level);case DetectionDismissed() when dismissed != null:
return dismissed(_that.place);case DetectionWatched() when watched != null:
return watched(_that.notice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LocationNotice notice)  started,required TResult Function( LocationNotice notice)  turnedOn,required TResult Function()  turnedOff,required TResult Function( DetectedPlace place,  VisitLevel level)  confirmed,required TResult Function( DetectedPlace place)  dismissed,required TResult Function( Option<LocationNotice> notice)  watched,}) {final _that = this;
switch (_that) {
case DetectionStarted():
return started(_that.notice);case DetectionTurnedOn():
return turnedOn(_that.notice);case DetectionTurnedOff():
return turnedOff();case DetectionConfirmed():
return confirmed(_that.place,_that.level);case DetectionDismissed():
return dismissed(_that.place);case DetectionWatched():
return watched(_that.notice);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LocationNotice notice)?  started,TResult? Function( LocationNotice notice)?  turnedOn,TResult? Function()?  turnedOff,TResult? Function( DetectedPlace place,  VisitLevel level)?  confirmed,TResult? Function( DetectedPlace place)?  dismissed,TResult? Function( Option<LocationNotice> notice)?  watched,}) {final _that = this;
switch (_that) {
case DetectionStarted() when started != null:
return started(_that.notice);case DetectionTurnedOn() when turnedOn != null:
return turnedOn(_that.notice);case DetectionTurnedOff() when turnedOff != null:
return turnedOff();case DetectionConfirmed() when confirmed != null:
return confirmed(_that.place,_that.level);case DetectionDismissed() when dismissed != null:
return dismissed(_that.place);case DetectionWatched() when watched != null:
return watched(_that.notice);case _:
  return null;

}
}

}

/// @nodoc


class DetectionStarted implements DetectionEvent {
  const DetectionStarted(this.notice);
  

 final  LocationNotice notice;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionStartedCopyWith<DetectionStarted> get copyWith => _$DetectionStartedCopyWithImpl<DetectionStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionStarted&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notice);
}

@override
String toString() {
    return 'DetectionEvent.started(notice: $notice)';
}


}

/// @nodoc
abstract mixin class $DetectionStartedCopyWith<$Res> implements $DetectionEventCopyWith<$Res> {
  factory $DetectionStartedCopyWith(DetectionStarted value, $Res Function(DetectionStarted) _then) = _$DetectionStartedCopyWithImpl;
@useResult
$Res call({
 LocationNotice notice
});




}
/// @nodoc
class _$DetectionStartedCopyWithImpl<$Res>
    implements $DetectionStartedCopyWith<$Res> {
  _$DetectionStartedCopyWithImpl(this._self, this._then);

  final DetectionStarted _self;
  final $Res Function(DetectionStarted) _then;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notice = null,}) {
  return _then(DetectionStarted(
null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as LocationNotice,
  ));
}


}

/// @nodoc


class DetectionTurnedOn implements DetectionEvent {
  const DetectionTurnedOn(this.notice);
  

 final  LocationNotice notice;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionTurnedOnCopyWith<DetectionTurnedOn> get copyWith => _$DetectionTurnedOnCopyWithImpl<DetectionTurnedOn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionTurnedOn&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notice);
}

@override
String toString() {
    return 'DetectionEvent.turnedOn(notice: $notice)';
}


}

/// @nodoc
abstract mixin class $DetectionTurnedOnCopyWith<$Res> implements $DetectionEventCopyWith<$Res> {
  factory $DetectionTurnedOnCopyWith(DetectionTurnedOn value, $Res Function(DetectionTurnedOn) _then) = _$DetectionTurnedOnCopyWithImpl;
@useResult
$Res call({
 LocationNotice notice
});




}
/// @nodoc
class _$DetectionTurnedOnCopyWithImpl<$Res>
    implements $DetectionTurnedOnCopyWith<$Res> {
  _$DetectionTurnedOnCopyWithImpl(this._self, this._then);

  final DetectionTurnedOn _self;
  final $Res Function(DetectionTurnedOn) _then;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notice = null,}) {
  return _then(DetectionTurnedOn(
null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as LocationNotice,
  ));
}


}

/// @nodoc


class DetectionTurnedOff implements DetectionEvent {
  const DetectionTurnedOff();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionTurnedOff);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetectionEvent.turnedOff()';
}


}




/// @nodoc


class DetectionConfirmed implements DetectionEvent {
  const DetectionConfirmed(this.place, this.level);
  

 final  DetectedPlace place;
 final  VisitLevel level;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionConfirmedCopyWith<DetectionConfirmed> get copyWith => _$DetectionConfirmedCopyWithImpl<DetectionConfirmed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionConfirmed&&(identical(other.place, place) || other.place == place)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place,level);
}

@override
String toString() {
    return 'DetectionEvent.confirmed(place: $place, level: $level)';
}


}

/// @nodoc
abstract mixin class $DetectionConfirmedCopyWith<$Res> implements $DetectionEventCopyWith<$Res> {
  factory $DetectionConfirmedCopyWith(DetectionConfirmed value, $Res Function(DetectionConfirmed) _then) = _$DetectionConfirmedCopyWithImpl;
@useResult
$Res call({
 DetectedPlace place, VisitLevel level
});


$DetectedPlaceCopyWith<$Res> get place;

}
/// @nodoc
class _$DetectionConfirmedCopyWithImpl<$Res>
    implements $DetectionConfirmedCopyWith<$Res> {
  _$DetectionConfirmedCopyWithImpl(this._self, this._then);

  final DetectionConfirmed _self;
  final $Res Function(DetectionConfirmed) _then;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? place = null,Object? level = null,}) {
  return _then(DetectionConfirmed(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as DetectedPlace,null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,
  ));
}

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectedPlaceCopyWith<$Res> get place {
  
  return $DetectedPlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

/// @nodoc


class DetectionDismissed implements DetectionEvent {
  const DetectionDismissed(this.place);
  

 final  DetectedPlace place;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionDismissedCopyWith<DetectionDismissed> get copyWith => _$DetectionDismissedCopyWithImpl<DetectionDismissed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionDismissed&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,place);
}

@override
String toString() {
    return 'DetectionEvent.dismissed(place: $place)';
}


}

/// @nodoc
abstract mixin class $DetectionDismissedCopyWith<$Res> implements $DetectionEventCopyWith<$Res> {
  factory $DetectionDismissedCopyWith(DetectionDismissed value, $Res Function(DetectionDismissed) _then) = _$DetectionDismissedCopyWithImpl;
@useResult
$Res call({
 DetectedPlace place
});


$DetectedPlaceCopyWith<$Res> get place;

}
/// @nodoc
class _$DetectionDismissedCopyWithImpl<$Res>
    implements $DetectionDismissedCopyWith<$Res> {
  _$DetectionDismissedCopyWithImpl(this._self, this._then);

  final DetectionDismissed _self;
  final $Res Function(DetectionDismissed) _then;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? place = null,}) {
  return _then(DetectionDismissed(
null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as DetectedPlace,
  ));
}

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectedPlaceCopyWith<$Res> get place {
  
  return $DetectedPlaceCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

/// @nodoc


class DetectionWatched implements DetectionEvent {
  const DetectionWatched(this.notice);
  

 final  Option<LocationNotice> notice;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionWatchedCopyWith<DetectionWatched> get copyWith => _$DetectionWatchedCopyWithImpl<DetectionWatched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionWatched&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,notice);
}

@override
String toString() {
    return 'DetectionEvent.watched(notice: $notice)';
}


}

/// @nodoc
abstract mixin class $DetectionWatchedCopyWith<$Res> implements $DetectionEventCopyWith<$Res> {
  factory $DetectionWatchedCopyWith(DetectionWatched value, $Res Function(DetectionWatched) _then) = _$DetectionWatchedCopyWithImpl;
@useResult
$Res call({
 Option<LocationNotice> notice
});




}
/// @nodoc
class _$DetectionWatchedCopyWithImpl<$Res>
    implements $DetectionWatchedCopyWith<$Res> {
  _$DetectionWatchedCopyWithImpl(this._self, this._then);

  final DetectionWatched _self;
  final $Res Function(DetectionWatched) _then;

/// Create a copy of DetectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notice = null,}) {
  return _then(DetectionWatched(
null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as Option<LocationNotice>,
  ));
}


}

/// @nodoc
mixin _$DetectionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetectionState()';
}


}

/// @nodoc
class $DetectionStateCopyWith<$Res>  {
$DetectionStateCopyWith(DetectionState _, $Res Function(DetectionState) __);
}


/// Adds pattern-matching-related methods to [DetectionState].
extension DetectionStatePatterns on DetectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DetectionLoading value)?  loading,TResult Function( DetectionReady value)?  ready,TResult Function( DetectionError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DetectionLoading() when loading != null:
return loading(_that);case DetectionReady() when ready != null:
return ready(_that);case DetectionError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DetectionLoading value)  loading,required TResult Function( DetectionReady value)  ready,required TResult Function( DetectionError value)  error,}){
final _that = this;
switch (_that) {
case DetectionLoading():
return loading(_that);case DetectionReady():
return ready(_that);case DetectionError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DetectionLoading value)?  loading,TResult? Function( DetectionReady value)?  ready,TResult? Function( DetectionError value)?  error,}){
final _that = this;
switch (_that) {
case DetectionLoading() when loading != null:
return loading(_that);case DetectionReady() when ready != null:
return ready(_that);case DetectionError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( bool on,  List<DetectedPlace> pending,  Option<LocationAccess> access,  Option<VisitFailure> failure,  Option<PlaceLog> log)?  ready,TResult Function( VisitFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DetectionLoading() when loading != null:
return loading();case DetectionReady() when ready != null:
return ready(_that.on,_that.pending,_that.access,_that.failure,_that.log);case DetectionError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( bool on,  List<DetectedPlace> pending,  Option<LocationAccess> access,  Option<VisitFailure> failure,  Option<PlaceLog> log)  ready,required TResult Function( VisitFailure failure)  error,}) {final _that = this;
switch (_that) {
case DetectionLoading():
return loading();case DetectionReady():
return ready(_that.on,_that.pending,_that.access,_that.failure,_that.log);case DetectionError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( bool on,  List<DetectedPlace> pending,  Option<LocationAccess> access,  Option<VisitFailure> failure,  Option<PlaceLog> log)?  ready,TResult? Function( VisitFailure failure)?  error,}) {final _that = this;
switch (_that) {
case DetectionLoading() when loading != null:
return loading();case DetectionReady() when ready != null:
return ready(_that.on,_that.pending,_that.access,_that.failure,_that.log);case DetectionError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class DetectionLoading implements DetectionState {
  const DetectionLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetectionState.loading()';
}


}




/// @nodoc


class DetectionReady implements DetectionState {
  const DetectionReady({required this.on, required  List<DetectedPlace> pending, required this.access, required this.failure, required this.log}): _pending = pending;
  

 final  bool on;
 final  List<DetectedPlace> _pending;
 List<DetectedPlace> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}

 final  Option<LocationAccess> access;
 final  Option<VisitFailure> failure;
 final  Option<PlaceLog> log;

/// Create a copy of DetectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionReadyCopyWith<DetectionReady> get copyWith => _$DetectionReadyCopyWithImpl<DetectionReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionReady&&(identical(other.on, on) || other.on == on)&&const DeepCollectionEquality().equals(other.pending, _pending)&&(identical(other.access, access) || other.access == access)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.log, log) || other.log == log));
}


@override
int get hashCode {
    return Object.hash(runtimeType,on,const DeepCollectionEquality().hash(_pending),access,failure,log);
}

@override
String toString() {
    return 'DetectionState.ready(on: $on, pending: $pending, access: $access, failure: $failure, log: $log)';
}


}

/// @nodoc
abstract mixin class $DetectionReadyCopyWith<$Res> implements $DetectionStateCopyWith<$Res> {
  factory $DetectionReadyCopyWith(DetectionReady value, $Res Function(DetectionReady) _then) = _$DetectionReadyCopyWithImpl;
@useResult
$Res call({
 bool on, List<DetectedPlace> pending, Option<LocationAccess> access, Option<VisitFailure> failure, Option<PlaceLog> log
});




}
/// @nodoc
class _$DetectionReadyCopyWithImpl<$Res>
    implements $DetectionReadyCopyWith<$Res> {
  _$DetectionReadyCopyWithImpl(this._self, this._then);

  final DetectionReady _self;
  final $Res Function(DetectionReady) _then;

/// Create a copy of DetectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? on = null,Object? pending = null,Object? access = null,Object? failure = null,Object? log = null,}) {
  return _then(DetectionReady(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<DetectedPlace>,access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as Option<LocationAccess>,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<VisitFailure>,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as Option<PlaceLog>,
  ));
}


}

/// @nodoc


class DetectionError implements DetectionState {
  const DetectionError(this.failure);
  

 final  VisitFailure failure;

/// Create a copy of DetectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionErrorCopyWith<DetectionError> get copyWith => _$DetectionErrorCopyWithImpl<DetectionError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'DetectionState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DetectionErrorCopyWith<$Res> implements $DetectionStateCopyWith<$Res> {
  factory $DetectionErrorCopyWith(DetectionError value, $Res Function(DetectionError) _then) = _$DetectionErrorCopyWithImpl;
@useResult
$Res call({
 VisitFailure failure
});


$VisitFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$DetectionErrorCopyWithImpl<$Res>
    implements $DetectionErrorCopyWith<$Res> {
  _$DetectionErrorCopyWithImpl(this._self, this._then);

  final DetectionError _self;
  final $Res Function(DetectionError) _then;

/// Create a copy of DetectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(DetectionError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisitFailure,
  ));
}

/// Create a copy of DetectionState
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
