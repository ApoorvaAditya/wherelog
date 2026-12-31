// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncFailure()';
}


}

/// @nodoc
class $SyncFailureCopyWith<$Res>  {
$SyncFailureCopyWith(SyncFailure _, $Res Function(SyncFailure) __);
}


/// Adds pattern-matching-related methods to [SyncFailure].
extension SyncFailurePatterns on SyncFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SyncNotSignedIn value)?  notSignedIn,TResult Function( SyncUnavailable value)?  unavailable,TResult Function( SyncRejected value)?  rejected,TResult Function( SyncStorageFailure value)?  storage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SyncNotSignedIn() when notSignedIn != null:
return notSignedIn(_that);case SyncUnavailable() when unavailable != null:
return unavailable(_that);case SyncRejected() when rejected != null:
return rejected(_that);case SyncStorageFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SyncNotSignedIn value)  notSignedIn,required TResult Function( SyncUnavailable value)  unavailable,required TResult Function( SyncRejected value)  rejected,required TResult Function( SyncStorageFailure value)  storage,}){
final _that = this;
switch (_that) {
case SyncNotSignedIn():
return notSignedIn(_that);case SyncUnavailable():
return unavailable(_that);case SyncRejected():
return rejected(_that);case SyncStorageFailure():
return storage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SyncNotSignedIn value)?  notSignedIn,TResult? Function( SyncUnavailable value)?  unavailable,TResult? Function( SyncRejected value)?  rejected,TResult? Function( SyncStorageFailure value)?  storage,}){
final _that = this;
switch (_that) {
case SyncNotSignedIn() when notSignedIn != null:
return notSignedIn(_that);case SyncUnavailable() when unavailable != null:
return unavailable(_that);case SyncRejected() when rejected != null:
return rejected(_that);case SyncStorageFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  notSignedIn,TResult Function()?  unavailable,TResult Function()?  rejected,TResult Function( VisitFailure failure)?  storage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SyncNotSignedIn() when notSignedIn != null:
return notSignedIn();case SyncUnavailable() when unavailable != null:
return unavailable();case SyncRejected() when rejected != null:
return rejected();case SyncStorageFailure() when storage != null:
return storage(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  notSignedIn,required TResult Function()  unavailable,required TResult Function()  rejected,required TResult Function( VisitFailure failure)  storage,}) {final _that = this;
switch (_that) {
case SyncNotSignedIn():
return notSignedIn();case SyncUnavailable():
return unavailable();case SyncRejected():
return rejected();case SyncStorageFailure():
return storage(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  notSignedIn,TResult? Function()?  unavailable,TResult? Function()?  rejected,TResult? Function( VisitFailure failure)?  storage,}) {final _that = this;
switch (_that) {
case SyncNotSignedIn() when notSignedIn != null:
return notSignedIn();case SyncUnavailable() when unavailable != null:
return unavailable();case SyncRejected() when rejected != null:
return rejected();case SyncStorageFailure() when storage != null:
return storage(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class SyncNotSignedIn implements SyncFailure {
  const SyncNotSignedIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncNotSignedIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncFailure.notSignedIn()';
}


}




/// @nodoc


class SyncUnavailable implements SyncFailure {
  const SyncUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncFailure.unavailable()';
}


}




/// @nodoc


class SyncRejected implements SyncFailure {
  const SyncRejected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncRejected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SyncFailure.rejected()';
}


}




/// @nodoc


class SyncStorageFailure implements SyncFailure {
  const SyncStorageFailure(this.failure);
  

 final  VisitFailure failure;

/// Create a copy of SyncFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStorageFailureCopyWith<SyncStorageFailure> get copyWith => _$SyncStorageFailureCopyWithImpl<SyncStorageFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStorageFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'SyncFailure.storage(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SyncStorageFailureCopyWith<$Res> implements $SyncFailureCopyWith<$Res> {
  factory $SyncStorageFailureCopyWith(SyncStorageFailure value, $Res Function(SyncStorageFailure) _then) = _$SyncStorageFailureCopyWithImpl;
@useResult
$Res call({
 VisitFailure failure
});


$VisitFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$SyncStorageFailureCopyWithImpl<$Res>
    implements $SyncStorageFailureCopyWith<$Res> {
  _$SyncStorageFailureCopyWithImpl(this._self, this._then);

  final SyncStorageFailure _self;
  final $Res Function(SyncStorageFailure) _then;

/// Create a copy of SyncFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(SyncStorageFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as VisitFailure,
  ));
}

/// Create a copy of SyncFailure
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
