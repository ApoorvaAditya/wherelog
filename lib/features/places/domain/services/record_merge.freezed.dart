// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_merge.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordMerge {

 List<VisitRecord> get records; List<VisitRecord> get toPush; int get pulled;
/// Create a copy of RecordMerge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordMergeCopyWith<RecordMerge> get copyWith => _$RecordMergeCopyWithImpl<RecordMerge>(this as RecordMerge, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordMerge;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordMerge&&const DeepCollectionEquality().equals(other.records, _this.records)&&const DeepCollectionEquality().equals(other.toPush, _this.toPush)&&(identical(other.pulled, _this.pulled) || other.pulled == _this.pulled));
}


@override
int get hashCode {
  final _this = this as RecordMerge;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.records),const DeepCollectionEquality().hash(_this.toPush),_this.pulled);
}

@override
String toString() {
  final _this = this as RecordMerge;
  return 'RecordMerge(records: ${_this.records}, toPush: ${_this.toPush}, pulled: ${_this.pulled})';
}


}

/// @nodoc
abstract mixin class $RecordMergeCopyWith<$Res>  {
  factory $RecordMergeCopyWith(RecordMerge value, $Res Function(RecordMerge) _then) = _$RecordMergeCopyWithImpl;
@useResult
$Res call({
 List<VisitRecord> records, List<VisitRecord> toPush, int pulled
});




}
/// @nodoc
class _$RecordMergeCopyWithImpl<$Res>
    implements $RecordMergeCopyWith<$Res> {
  _$RecordMergeCopyWithImpl(this._self, this._then);

  final RecordMerge _self;
  final $Res Function(RecordMerge) _then;

/// Create a copy of RecordMerge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? records = null,Object? toPush = null,Object? pulled = null,}) {
  return _then(RecordMerge(
records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<VisitRecord>,toPush: null == toPush ? _self.toPush : toPush // ignore: cast_nullable_to_non_nullable
as List<VisitRecord>,pulled: null == pulled ? _self.pulled : pulled // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordMerge].
extension RecordMergePatterns on RecordMerge {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordMerge value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordMerge() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordMerge value)  $default,){
final _that = this;
switch (_that) {
case _RecordMerge():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordMerge value)?  $default,){
final _that = this;
switch (_that) {
case _RecordMerge() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VisitRecord> records,  List<VisitRecord> toPush,  int pulled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordMerge() when $default != null:
return $default(_that.records,_that.toPush,_that.pulled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VisitRecord> records,  List<VisitRecord> toPush,  int pulled)  $default,) {final _that = this;
switch (_that) {
case _RecordMerge():
return $default(_that.records,_that.toPush,_that.pulled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VisitRecord> records,  List<VisitRecord> toPush,  int pulled)?  $default,) {final _that = this;
switch (_that) {
case _RecordMerge() when $default != null:
return $default(_that.records,_that.toPush,_that.pulled);case _:
  return null;

}
}

}

/// @nodoc


class _RecordMerge implements RecordMerge {
  const _RecordMerge({required  List<VisitRecord> records, required  List<VisitRecord> toPush, required this.pulled}): _records = records,_toPush = toPush;
  

 final  List<VisitRecord> _records;
@override List<VisitRecord> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}

 final  List<VisitRecord> _toPush;
@override List<VisitRecord> get toPush {
  if (_toPush is EqualUnmodifiableListView) return _toPush;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_toPush);
}

@override final  int pulled;

/// Create a copy of RecordMerge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordMergeCopyWith<_RecordMerge> get copyWith => __$RecordMergeCopyWithImpl<_RecordMerge>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordMerge&&const DeepCollectionEquality().equals(other.records, _records)&&const DeepCollectionEquality().equals(other.toPush, _toPush)&&(identical(other.pulled, pulled) || other.pulled == pulled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_records),const DeepCollectionEquality().hash(_toPush),pulled);
}

@override
String toString() {
    return 'RecordMerge(records: $records, toPush: $toPush, pulled: $pulled)';
}


}

/// @nodoc
abstract mixin class _$RecordMergeCopyWith<$Res> implements $RecordMergeCopyWith<$Res> {
  factory _$RecordMergeCopyWith(_RecordMerge value, $Res Function(_RecordMerge) _then) = __$RecordMergeCopyWithImpl;
@override @useResult
$Res call({
 List<VisitRecord> records, List<VisitRecord> toPush, int pulled
});




}
/// @nodoc
class __$RecordMergeCopyWithImpl<$Res>
    implements _$RecordMergeCopyWith<$Res> {
  __$RecordMergeCopyWithImpl(this._self, this._then);

  final _RecordMerge _self;
  final $Res Function(_RecordMerge) _then;

/// Create a copy of RecordMerge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? records = null,Object? toPush = null,Object? pulled = null,}) {
  return _then(_RecordMerge(
records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<VisitRecord>,toPush: null == toPush ? _self._toPush : toPush // ignore: cast_nullable_to_non_nullable
as List<VisitRecord>,pulled: null == pulled ? _self.pulled : pulled // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
