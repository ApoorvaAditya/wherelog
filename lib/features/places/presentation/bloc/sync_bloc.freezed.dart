// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent()';
}


}

/// @nodoc
class $SyncEventCopyWith<$Res>  {
$SyncEventCopyWith(SyncEvent _, $Res Function(SyncEvent) __);
}


/// Adds pattern-matching-related methods to [SyncEvent].
extension SyncEventPatterns on SyncEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SyncStarted value)?  started,TResult Function( SyncRequested value)?  requested,TResult Function( SyncSignedInChanged value)?  signedInChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SyncStarted() when started != null:
return started(_that);case SyncRequested() when requested != null:
return requested(_that);case SyncSignedInChanged() when signedInChanged != null:
return signedInChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SyncStarted value)  started,required TResult Function( SyncRequested value)  requested,required TResult Function( SyncSignedInChanged value)  signedInChanged,}){
final _that = this;
switch (_that) {
case SyncStarted():
return started(_that);case SyncRequested():
return requested(_that);case SyncSignedInChanged():
return signedInChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SyncStarted value)?  started,TResult? Function( SyncRequested value)?  requested,TResult? Function( SyncSignedInChanged value)?  signedInChanged,}){
final _that = this;
switch (_that) {
case SyncStarted() when started != null:
return started(_that);case SyncRequested() when requested != null:
return requested(_that);case SyncSignedInChanged() when signedInChanged != null:
return signedInChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  requested,TResult Function( AuthState auth)?  signedInChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SyncStarted() when started != null:
return started();case SyncRequested() when requested != null:
return requested();case SyncSignedInChanged() when signedInChanged != null:
return signedInChanged(_that.auth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  requested,required TResult Function( AuthState auth)  signedInChanged,}) {final _that = this;
switch (_that) {
case SyncStarted():
return started();case SyncRequested():
return requested();case SyncSignedInChanged():
return signedInChanged(_that.auth);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  requested,TResult? Function( AuthState auth)?  signedInChanged,}) {final _that = this;
switch (_that) {
case SyncStarted() when started != null:
return started();case SyncRequested() when requested != null:
return requested();case SyncSignedInChanged() when signedInChanged != null:
return signedInChanged(_that.auth);case _:
  return null;

}
}

}

/// @nodoc


class SyncStarted implements SyncEvent {
  const SyncStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent.started()';
}


}




/// @nodoc


class SyncRequested implements SyncEvent {
  const SyncRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncEvent.requested()';
}


}




/// @nodoc


class SyncSignedInChanged implements SyncEvent {
  const SyncSignedInChanged(this.auth);
  

 final  AuthState auth;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncSignedInChangedCopyWith<SyncSignedInChanged> get copyWith => _$SyncSignedInChangedCopyWithImpl<SyncSignedInChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncSignedInChanged&&(identical(other.auth, auth) || other.auth == auth));
}


@override
int get hashCode {
    return Object.hash(runtimeType,auth);
}

@override
String toString() {
    return 'SyncEvent.signedInChanged(auth: $auth)';
}


}

/// @nodoc
abstract mixin class $SyncSignedInChangedCopyWith<$Res> implements $SyncEventCopyWith<$Res> {
  factory $SyncSignedInChangedCopyWith(SyncSignedInChanged value, $Res Function(SyncSignedInChanged) _then) = _$SyncSignedInChangedCopyWithImpl;
@useResult
$Res call({
 AuthState auth
});


$AuthStateCopyWith<$Res> get auth;

}
/// @nodoc
class _$SyncSignedInChangedCopyWithImpl<$Res>
    implements $SyncSignedInChangedCopyWith<$Res> {
  _$SyncSignedInChangedCopyWithImpl(this._self, this._then);

  final SyncSignedInChanged _self;
  final $Res Function(SyncSignedInChanged) _then;

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? auth = null,}) {
  return _then(SyncSignedInChanged(
null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthState,
  ));
}

/// Create a copy of SyncEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthStateCopyWith<$Res> get auth {
  
  return $AuthStateCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}
}

/// @nodoc
mixin _$SyncState {

 bool get signedIn; Option<SyncFailure> get failure; Option<PlaceLog> get log;
/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStateCopyWith<SyncState> get copyWith => _$SyncStateCopyWithImpl<SyncState>(this as SyncState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncState&&(identical(other.signedIn, _this.signedIn) || other.signedIn == _this.signedIn)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.log, _this.log) || other.log == _this.log));
}


@override
int get hashCode {
  final _this = this as SyncState;
  return Object.hash(runtimeType,_this.signedIn,_this.failure,_this.log);
}

@override
String toString() {
  final _this = this as SyncState;
  return 'SyncState(signedIn: ${_this.signedIn}, failure: ${_this.failure}, log: ${_this.log})';
}


}

/// @nodoc
abstract mixin class $SyncStateCopyWith<$Res>  {
  factory $SyncStateCopyWith(SyncState value, $Res Function(SyncState) _then) = _$SyncStateCopyWithImpl;
@useResult
$Res call({
 bool signedIn, Option<SyncFailure> failure, Option<PlaceLog> log
});




}
/// @nodoc
class _$SyncStateCopyWithImpl<$Res>
    implements $SyncStateCopyWith<$Res> {
  _$SyncStateCopyWithImpl(this._self, this._then);

  final SyncState _self;
  final $Res Function(SyncState) _then;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signedIn = null,Object? failure = null,Object? log = null,}) {
  return _then(SyncState(
signedIn: null == signedIn ? _self.signedIn : signedIn // ignore: cast_nullable_to_non_nullable
as bool,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<SyncFailure>,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as Option<PlaceLog>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncState].
extension SyncStatePatterns on SyncState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncState value)  $default,){
final _that = this;
switch (_that) {
case _SyncState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncState value)?  $default,){
final _that = this;
switch (_that) {
case _SyncState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool signedIn,  Option<SyncFailure> failure,  Option<PlaceLog> log)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncState() when $default != null:
return $default(_that.signedIn,_that.failure,_that.log);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool signedIn,  Option<SyncFailure> failure,  Option<PlaceLog> log)  $default,) {final _that = this;
switch (_that) {
case _SyncState():
return $default(_that.signedIn,_that.failure,_that.log);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool signedIn,  Option<SyncFailure> failure,  Option<PlaceLog> log)?  $default,) {final _that = this;
switch (_that) {
case _SyncState() when $default != null:
return $default(_that.signedIn,_that.failure,_that.log);case _:
  return null;

}
}

}

/// @nodoc


class _SyncState implements SyncState {
  const _SyncState({required this.signedIn, required this.failure, required this.log});
  

@override final  bool signedIn;
@override final  Option<SyncFailure> failure;
@override final  Option<PlaceLog> log;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStateCopyWith<_SyncState> get copyWith => __$SyncStateCopyWithImpl<_SyncState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncState&&(identical(other.signedIn, signedIn) || other.signedIn == signedIn)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.log, log) || other.log == log));
}


@override
int get hashCode {
    return Object.hash(runtimeType,signedIn,failure,log);
}

@override
String toString() {
    return 'SyncState(signedIn: $signedIn, failure: $failure, log: $log)';
}


}

/// @nodoc
abstract mixin class _$SyncStateCopyWith<$Res> implements $SyncStateCopyWith<$Res> {
  factory _$SyncStateCopyWith(_SyncState value, $Res Function(_SyncState) _then) = __$SyncStateCopyWithImpl;
@override @useResult
$Res call({
 bool signedIn, Option<SyncFailure> failure, Option<PlaceLog> log
});




}
/// @nodoc
class __$SyncStateCopyWithImpl<$Res>
    implements _$SyncStateCopyWith<$Res> {
  __$SyncStateCopyWithImpl(this._self, this._then);

  final _SyncState _self;
  final $Res Function(_SyncState) _then;

/// Create a copy of SyncState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signedIn = null,Object? failure = null,Object? log = null,}) {
  return _then(_SyncState(
signedIn: null == signedIn ? _self.signedIn : signedIn // ignore: cast_nullable_to_non_nullable
as bool,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<SyncFailure>,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as Option<PlaceLog>,
  ));
}


}

// dart format on
