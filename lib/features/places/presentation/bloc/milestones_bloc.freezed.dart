// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'milestones_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MilestonesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestonesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MilestonesEvent()';
}


}

/// @nodoc
class $MilestonesEventCopyWith<$Res>  {
$MilestonesEventCopyWith(MilestonesEvent _, $Res Function(MilestonesEvent) __);
}


/// Adds pattern-matching-related methods to [MilestonesEvent].
extension MilestonesEventPatterns on MilestonesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MilestonesRequested value)?  requested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MilestonesRequested() when requested != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MilestonesRequested value)  requested,}){
final _that = this;
switch (_that) {
case MilestonesRequested():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MilestonesRequested value)?  requested,}){
final _that = this;
switch (_that) {
case MilestonesRequested() when requested != null:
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
case MilestonesRequested() when requested != null:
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
case MilestonesRequested():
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
case MilestonesRequested() when requested != null:
return requested();case _:
  return null;

}
}

}

/// @nodoc


class MilestonesRequested implements MilestonesEvent {
  const MilestonesRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestonesRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MilestonesEvent.requested()';
}


}




/// @nodoc
mixin _$MilestonesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestonesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MilestonesState()';
}


}

/// @nodoc
class $MilestonesStateCopyWith<$Res>  {
$MilestonesStateCopyWith(MilestonesState _, $Res Function(MilestonesState) __);
}


/// Adds pattern-matching-related methods to [MilestonesState].
extension MilestonesStatePatterns on MilestonesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MilestonesLoading value)?  loading,TResult Function( MilestonesLoaded value)?  loaded,TResult Function( MilestonesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MilestonesLoading() when loading != null:
return loading(_that);case MilestonesLoaded() when loaded != null:
return loaded(_that);case MilestonesError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MilestonesLoading value)  loading,required TResult Function( MilestonesLoaded value)  loaded,required TResult Function( MilestonesError value)  error,}){
final _that = this;
switch (_that) {
case MilestonesLoading():
return loading(_that);case MilestonesLoaded():
return loaded(_that);case MilestonesError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MilestonesLoading value)?  loading,TResult? Function( MilestonesLoaded value)?  loaded,TResult? Function( MilestonesError value)?  error,}){
final _that = this;
switch (_that) {
case MilestonesLoading() when loading != null:
return loading(_that);case MilestonesLoaded() when loaded != null:
return loaded(_that);case MilestonesError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Milestone> milestones)?  loaded,TResult Function( VisitFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MilestonesLoading() when loading != null:
return loading();case MilestonesLoaded() when loaded != null:
return loaded(_that.milestones);case MilestonesError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Milestone> milestones)  loaded,required TResult Function( VisitFailure failure)  error,}) {final _that = this;
switch (_that) {
case MilestonesLoading():
return loading();case MilestonesLoaded():
return loaded(_that.milestones);case MilestonesError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Milestone> milestones)?  loaded,TResult? Function( VisitFailure failure)?  error,}) {final _that = this;
switch (_that) {
case MilestonesLoading() when loading != null:
return loading();case MilestonesLoaded() when loaded != null:
return loaded(_that.milestones);case MilestonesError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class MilestonesLoading implements MilestonesState {
  const MilestonesLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestonesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MilestonesState.loading()';
}


}




/// @nodoc


class MilestonesLoaded implements MilestonesState {
  const MilestonesLoaded( List<Milestone> milestones): _milestones = milestones;
  

 final  List<Milestone> _milestones;
 List<Milestone> get milestones {
  if (_milestones is EqualUnmodifiableListView) return _milestones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_milestones);
}


/// Create a copy of MilestonesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilestonesLoadedCopyWith<MilestonesLoaded> get copyWith => _$MilestonesLoadedCopyWithImpl<MilestonesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestonesLoaded&&const DeepCollectionEquality().equals(other.milestones, _milestones));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_milestones));
}

@override
String toString() {
    return 'MilestonesState.loaded(milestones: $milestones)';
}


}

/// @nodoc
abstract mixin class $MilestonesLoadedCopyWith<$Res> implements $MilestonesStateCopyWith<$Res> {
  factory $MilestonesLoadedCopyWith(MilestonesLoaded value, $Res Function(MilestonesLoaded) _then) = _$MilestonesLoadedCopyWithImpl;
@useResult
$Res call({
 List<Milestone> milestones
});




}
/// @nodoc
class _$MilestonesLoadedCopyWithImpl<$Res>
    implements $MilestonesLoadedCopyWith<$Res> {
  _$MilestonesLoadedCopyWithImpl(this._self, this._then);

  final MilestonesLoaded _self;
  final $Res Function(MilestonesLoaded) _then;

/// Create a copy of MilestonesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? milestones = null,}) {
  return _then(MilestonesLoaded(
null == milestones ? _self._milestones : milestones // ignore: cast_nullable_to_non_nullable
as List<Milestone>,
  ));
}


}

/// @nodoc


class MilestonesError implements MilestonesState {
  const MilestonesError(this.failure);
  

 final  VisitFailure failure;

/// Create a copy of MilestonesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilestonesErrorCopyWith<MilestonesError> get copyWith => _$MilestonesErrorCopyWithImpl<MilestonesError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestonesError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'MilestonesState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MilestonesErrorCopyWith<$Res> implements $MilestonesStateCopyWith<$Res> {
  factory $MilestonesErrorCopyWith(MilestonesError value, $Res Function(MilestonesError) _then) = _$MilestonesErrorCopyWithImpl;
@useResult
$Res call({
 VisitFailure failure
});


$VisitFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MilestonesErrorCopyWithImpl<$Res>
    implements $MilestonesErrorCopyWith<$Res> {
  _$MilestonesErrorCopyWithImpl(this._self, this._then);

  final MilestonesError _self;
  final $Res Function(MilestonesError) _then;

/// Create a copy of MilestonesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(MilestonesError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisitFailure,
  ));
}

/// Create a copy of MilestonesState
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
