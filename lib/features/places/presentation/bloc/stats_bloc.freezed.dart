// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatsEvent()';
}


}

/// @nodoc
class $StatsEventCopyWith<$Res>  {
$StatsEventCopyWith(StatsEvent _, $Res Function(StatsEvent) __);
}


/// Adds pattern-matching-related methods to [StatsEvent].
extension StatsEventPatterns on StatsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StatsRequested value)?  requested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StatsRequested() when requested != null:
return requested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StatsRequested value)  requested,}){
final _that = this;
switch (_that) {
case StatsRequested():
return requested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StatsRequested value)?  requested,}){
final _that = this;
switch (_that) {
case StatsRequested() when requested != null:
return requested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  requested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StatsRequested() when requested != null:
return requested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  requested,}) {final _that = this;
switch (_that) {
case StatsRequested():
return requested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  requested,}) {final _that = this;
switch (_that) {
case StatsRequested() when requested != null:
return requested();case _:
  return null;

}
}

}

/// @nodoc


class StatsRequested implements StatsEvent {
  const StatsRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatsEvent.requested()';
}


}




/// @nodoc
mixin _$StatsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatsState()';
}


}

/// @nodoc
class $StatsStateCopyWith<$Res>  {
$StatsStateCopyWith(StatsState _, $Res Function(StatsState) __);
}


/// Adds pattern-matching-related methods to [StatsState].
extension StatsStatePatterns on StatsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StatsLoading value)?  loading,TResult Function( StatsLoaded value)?  loaded,TResult Function( StatsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StatsLoading() when loading != null:
return loading(_that);case StatsLoaded() when loaded != null:
return loaded(_that);case StatsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StatsLoading value)  loading,required TResult Function( StatsLoaded value)  loaded,required TResult Function( StatsError value)  error,}){
final _that = this;
switch (_that) {
case StatsLoading():
return loading(_that);case StatsLoaded():
return loaded(_that);case StatsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StatsLoading value)?  loading,TResult? Function( StatsLoaded value)?  loaded,TResult? Function( StatsError value)?  error,}){
final _that = this;
switch (_that) {
case StatsLoading() when loading != null:
return loading(_that);case StatsLoaded() when loaded != null:
return loaded(_that);case StatsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<PlaceTally> tallies)?  loaded,TResult Function( VisitFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StatsLoading() when loading != null:
return loading();case StatsLoaded() when loaded != null:
return loaded(_that.tallies);case StatsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<PlaceTally> tallies)  loaded,required TResult Function( VisitFailure failure)  error,}) {final _that = this;
switch (_that) {
case StatsLoading():
return loading();case StatsLoaded():
return loaded(_that.tallies);case StatsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<PlaceTally> tallies)?  loaded,TResult? Function( VisitFailure failure)?  error,}) {final _that = this;
switch (_that) {
case StatsLoading() when loading != null:
return loading();case StatsLoaded() when loaded != null:
return loaded(_that.tallies);case StatsError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class StatsLoading implements StatsState {
  const StatsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatsState.loading()';
}


}




/// @nodoc


class StatsLoaded implements StatsState {
  const StatsLoaded( List<PlaceTally> tallies): _tallies = tallies;
  

 final  List<PlaceTally> _tallies;
 List<PlaceTally> get tallies {
  if (_tallies is EqualUnmodifiableListView) return _tallies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tallies);
}


/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsLoadedCopyWith<StatsLoaded> get copyWith => _$StatsLoadedCopyWithImpl<StatsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsLoaded&&const DeepCollectionEquality().equals(other.tallies, _tallies));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tallies));
}

@override
String toString() {
    return 'StatsState.loaded(tallies: $tallies)';
}


}

/// @nodoc
abstract mixin class $StatsLoadedCopyWith<$Res> implements $StatsStateCopyWith<$Res> {
  factory $StatsLoadedCopyWith(StatsLoaded value, $Res Function(StatsLoaded) _then) = _$StatsLoadedCopyWithImpl;
@useResult
$Res call({
 List<PlaceTally> tallies
});




}
/// @nodoc
class _$StatsLoadedCopyWithImpl<$Res>
    implements $StatsLoadedCopyWith<$Res> {
  _$StatsLoadedCopyWithImpl(this._self, this._then);

  final StatsLoaded _self;
  final $Res Function(StatsLoaded) _then;

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tallies = null,}) {
  return _then(StatsLoaded(
null == tallies ? _self._tallies : tallies // ignore: cast_nullable_to_non_nullable
as List<PlaceTally>,
  ));
}


}

/// @nodoc


class StatsError implements StatsState {
  const StatsError(this.failure);
  

 final  VisitFailure failure;

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsErrorCopyWith<StatsError> get copyWith => _$StatsErrorCopyWithImpl<StatsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'StatsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $StatsErrorCopyWith<$Res> implements $StatsStateCopyWith<$Res> {
  factory $StatsErrorCopyWith(StatsError value, $Res Function(StatsError) _then) = _$StatsErrorCopyWithImpl;
@useResult
$Res call({
 VisitFailure failure
});


$VisitFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$StatsErrorCopyWithImpl<$Res>
    implements $StatsErrorCopyWith<$Res> {
  _$StatsErrorCopyWithImpl(this._self, this._then);

  final StatsError _self;
  final $Res Function(StatsError) _then;

/// Create a copy of StatsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(StatsError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisitFailure,
  ));
}

/// Create a copy of StatsState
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
