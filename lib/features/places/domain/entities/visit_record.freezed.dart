// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitRecord {

 UniqueId get id; PlaceRef get place; VisitLevel get level; Option<CalendarDate> get date; VisitSource get source;/// When the record last changed, for "latest edit wins" sync.
 DateTime get updatedAt;/// The mark was cleared. Kept, rather than deleted, so that a clear
/// syncs to other devices like any other edit.
 bool get removed;
/// Create a copy of VisitRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitRecordCopyWith<VisitRecord> get copyWith => _$VisitRecordCopyWithImpl<VisitRecord>(this as VisitRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisitRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.removed, _this.removed) || other.removed == _this.removed));
}


@override
int get hashCode {
  final _this = this as VisitRecord;
  return Object.hash(runtimeType,_this.id,_this.place,_this.level,_this.date,_this.source,_this.updatedAt,_this.removed);
}

@override
String toString() {
  final _this = this as VisitRecord;
  return 'VisitRecord(id: ${_this.id}, place: ${_this.place}, level: ${_this.level}, date: ${_this.date}, source: ${_this.source}, updatedAt: ${_this.updatedAt}, removed: ${_this.removed})';
}


}

/// @nodoc
abstract mixin class $VisitRecordCopyWith<$Res>  {
  factory $VisitRecordCopyWith(VisitRecord value, $Res Function(VisitRecord) _then) = _$VisitRecordCopyWithImpl;
@useResult
$Res call({
 UniqueId id, PlaceRef place, VisitLevel level, Option<CalendarDate> date, VisitSource source, DateTime updatedAt, bool removed
});


$PlaceRefCopyWith<$Res> get place;

}
/// @nodoc
class _$VisitRecordCopyWithImpl<$Res>
    implements $VisitRecordCopyWith<$Res> {
  _$VisitRecordCopyWithImpl(this._self, this._then);

  final VisitRecord _self;
  final $Res Function(VisitRecord) _then;

/// Create a copy of VisitRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? place = null,Object? level = null,Object? date = null,Object? source = null,Object? updatedAt = null,Object? removed = null,}) {
  return _then(VisitRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VisitSource,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of VisitRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}


/// Adds pattern-matching-related methods to [VisitRecord].
extension VisitRecordPatterns on VisitRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitRecord value)  $default,){
final _that = this;
switch (_that) {
case _VisitRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitRecord value)?  $default,){
final _that = this;
switch (_that) {
case _VisitRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UniqueId id,  PlaceRef place,  VisitLevel level,  Option<CalendarDate> date,  VisitSource source,  DateTime updatedAt,  bool removed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitRecord() when $default != null:
return $default(_that.id,_that.place,_that.level,_that.date,_that.source,_that.updatedAt,_that.removed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UniqueId id,  PlaceRef place,  VisitLevel level,  Option<CalendarDate> date,  VisitSource source,  DateTime updatedAt,  bool removed)  $default,) {final _that = this;
switch (_that) {
case _VisitRecord():
return $default(_that.id,_that.place,_that.level,_that.date,_that.source,_that.updatedAt,_that.removed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UniqueId id,  PlaceRef place,  VisitLevel level,  Option<CalendarDate> date,  VisitSource source,  DateTime updatedAt,  bool removed)?  $default,) {final _that = this;
switch (_that) {
case _VisitRecord() when $default != null:
return $default(_that.id,_that.place,_that.level,_that.date,_that.source,_that.updatedAt,_that.removed);case _:
  return null;

}
}

}

/// @nodoc


class _VisitRecord implements VisitRecord {
  const _VisitRecord({required this.id, required this.place, required this.level, required this.date, required this.source, required this.updatedAt, this.removed = false});
  

@override final  UniqueId id;
@override final  PlaceRef place;
@override final  VisitLevel level;
@override final  Option<CalendarDate> date;
@override final  VisitSource source;
/// When the record last changed, for "latest edit wins" sync.
@override final  DateTime updatedAt;
/// The mark was cleared. Kept, rather than deleted, so that a clear
/// syncs to other devices like any other edit.
@override@JsonKey() final  bool removed;

/// Create a copy of VisitRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitRecordCopyWith<_VisitRecord> get copyWith => __$VisitRecordCopyWithImpl<_VisitRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.place, place) || other.place == place)&&(identical(other.level, level) || other.level == level)&&(identical(other.date, date) || other.date == date)&&(identical(other.source, source) || other.source == source)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.removed, removed) || other.removed == removed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,place,level,date,source,updatedAt,removed);
}

@override
String toString() {
    return 'VisitRecord(id: $id, place: $place, level: $level, date: $date, source: $source, updatedAt: $updatedAt, removed: $removed)';
}


}

/// @nodoc
abstract mixin class _$VisitRecordCopyWith<$Res> implements $VisitRecordCopyWith<$Res> {
  factory _$VisitRecordCopyWith(_VisitRecord value, $Res Function(_VisitRecord) _then) = __$VisitRecordCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, PlaceRef place, VisitLevel level, Option<CalendarDate> date, VisitSource source, DateTime updatedAt, bool removed
});


@override $PlaceRefCopyWith<$Res> get place;

}
/// @nodoc
class __$VisitRecordCopyWithImpl<$Res>
    implements _$VisitRecordCopyWith<$Res> {
  __$VisitRecordCopyWithImpl(this._self, this._then);

  final _VisitRecord _self;
  final $Res Function(_VisitRecord) _then;

/// Create a copy of VisitRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? place = null,Object? level = null,Object? date = null,Object? source = null,Object? updatedAt = null,Object? removed = null,}) {
  return _then(_VisitRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as PlaceRef,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as VisitLevel,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VisitSource,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VisitRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceRefCopyWith<$Res> get place {
  
  return $PlaceRefCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

// dart format on
