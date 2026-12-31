// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_local_data_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoredVisitRecords {

 List<VisitRecordModel> get models; int get unreadable;
/// Create a copy of StoredVisitRecords
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoredVisitRecordsCopyWith<StoredVisitRecords> get copyWith => _$StoredVisitRecordsCopyWithImpl<StoredVisitRecords>(this as StoredVisitRecords, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoredVisitRecords;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoredVisitRecords&&const DeepCollectionEquality().equals(other.models, _this.models)&&(identical(other.unreadable, _this.unreadable) || other.unreadable == _this.unreadable));
}


@override
int get hashCode {
  final _this = this as StoredVisitRecords;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.models),_this.unreadable);
}

@override
String toString() {
  final _this = this as StoredVisitRecords;
  return 'StoredVisitRecords(models: ${_this.models}, unreadable: ${_this.unreadable})';
}


}

/// @nodoc
abstract mixin class $StoredVisitRecordsCopyWith<$Res>  {
  factory $StoredVisitRecordsCopyWith(StoredVisitRecords value, $Res Function(StoredVisitRecords) _then) = _$StoredVisitRecordsCopyWithImpl;
@useResult
$Res call({
 List<VisitRecordModel> models, int unreadable
});




}
/// @nodoc
class _$StoredVisitRecordsCopyWithImpl<$Res>
    implements $StoredVisitRecordsCopyWith<$Res> {
  _$StoredVisitRecordsCopyWithImpl(this._self, this._then);

  final StoredVisitRecords _self;
  final $Res Function(StoredVisitRecords) _then;

/// Create a copy of StoredVisitRecords
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? models = null,Object? unreadable = null,}) {
  return _then(StoredVisitRecords(
models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as List<VisitRecordModel>,unreadable: null == unreadable ? _self.unreadable : unreadable // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StoredVisitRecords].
extension StoredVisitRecordsPatterns on StoredVisitRecords {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoredVisitRecords value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoredVisitRecords() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoredVisitRecords value)  $default,){
final _that = this;
switch (_that) {
case _StoredVisitRecords():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoredVisitRecords value)?  $default,){
final _that = this;
switch (_that) {
case _StoredVisitRecords() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VisitRecordModel> models,  int unreadable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoredVisitRecords() when $default != null:
return $default(_that.models,_that.unreadable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VisitRecordModel> models,  int unreadable)  $default,) {final _that = this;
switch (_that) {
case _StoredVisitRecords():
return $default(_that.models,_that.unreadable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VisitRecordModel> models,  int unreadable)?  $default,) {final _that = this;
switch (_that) {
case _StoredVisitRecords() when $default != null:
return $default(_that.models,_that.unreadable);case _:
  return null;

}
}

}

/// @nodoc


class _StoredVisitRecords implements StoredVisitRecords {
  const _StoredVisitRecords({required  List<VisitRecordModel> models, required this.unreadable}): _models = models;
  

 final  List<VisitRecordModel> _models;
@override List<VisitRecordModel> get models {
  if (_models is EqualUnmodifiableListView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_models);
}

@override final  int unreadable;

/// Create a copy of StoredVisitRecords
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoredVisitRecordsCopyWith<_StoredVisitRecords> get copyWith => __$StoredVisitRecordsCopyWithImpl<_StoredVisitRecords>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoredVisitRecords&&const DeepCollectionEquality().equals(other.models, _models)&&(identical(other.unreadable, unreadable) || other.unreadable == unreadable));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_models),unreadable);
}

@override
String toString() {
    return 'StoredVisitRecords(models: $models, unreadable: $unreadable)';
}


}

/// @nodoc
abstract mixin class _$StoredVisitRecordsCopyWith<$Res> implements $StoredVisitRecordsCopyWith<$Res> {
  factory _$StoredVisitRecordsCopyWith(_StoredVisitRecords value, $Res Function(_StoredVisitRecords) _then) = __$StoredVisitRecordsCopyWithImpl;
@override @useResult
$Res call({
 List<VisitRecordModel> models, int unreadable
});




}
/// @nodoc
class __$StoredVisitRecordsCopyWithImpl<$Res>
    implements _$StoredVisitRecordsCopyWith<$Res> {
  __$StoredVisitRecordsCopyWithImpl(this._self, this._then);

  final _StoredVisitRecords _self;
  final $Res Function(_StoredVisitRecords) _then;

/// Create a copy of StoredVisitRecords
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? models = null,Object? unreadable = null,}) {
  return _then(_StoredVisitRecords(
models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as List<VisitRecordModel>,unreadable: null == unreadable ? _self.unreadable : unreadable // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
