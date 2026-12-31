// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_record_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VisitRecordModel {

 String get id; String get place; String get level; String get source; String get updatedAt; String? get date; bool? get removed;
/// Create a copy of VisitRecordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitRecordModelCopyWith<VisitRecordModel> get copyWith => _$VisitRecordModelCopyWithImpl<VisitRecordModel>(this as VisitRecordModel, _$identity);

  /// Serializes this VisitRecordModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VisitRecordModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitRecordModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.removed, _this.removed) || other.removed == _this.removed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VisitRecordModel;
  return Object.hash(runtimeType,_this.id,_this.place,_this.level,_this.source,_this.updatedAt,_this.date,_this.removed);
}

@override
String toString() {
  final _this = this as VisitRecordModel;
  return 'VisitRecordModel(id: ${_this.id}, place: ${_this.place}, level: ${_this.level}, source: ${_this.source}, updatedAt: ${_this.updatedAt}, date: ${_this.date}, removed: ${_this.removed})';
}


}

/// @nodoc
abstract mixin class $VisitRecordModelCopyWith<$Res>  {
  factory $VisitRecordModelCopyWith(VisitRecordModel value, $Res Function(VisitRecordModel) _then) = _$VisitRecordModelCopyWithImpl;
@useResult
$Res call({
 String id, String place, String level, String source, String updatedAt, String? date, bool? removed
});




}
/// @nodoc
class _$VisitRecordModelCopyWithImpl<$Res>
    implements $VisitRecordModelCopyWith<$Res> {
  _$VisitRecordModelCopyWithImpl(this._self, this._then);

  final VisitRecordModel _self;
  final $Res Function(VisitRecordModel) _then;

/// Create a copy of VisitRecordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? place = null,Object? level = null,Object? source = null,Object? updatedAt = null,Object? date = freezed,Object? removed = freezed,}) {
  return _then(VisitRecordModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,removed: freezed == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitRecordModel].
extension VisitRecordModelPatterns on VisitRecordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitRecordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitRecordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitRecordModel value)  $default,){
final _that = this;
switch (_that) {
case _VisitRecordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitRecordModel value)?  $default,){
final _that = this;
switch (_that) {
case _VisitRecordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String place,  String level,  String source,  String updatedAt,  String? date,  bool? removed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitRecordModel() when $default != null:
return $default(_that.id,_that.place,_that.level,_that.source,_that.updatedAt,_that.date,_that.removed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String place,  String level,  String source,  String updatedAt,  String? date,  bool? removed)  $default,) {final _that = this;
switch (_that) {
case _VisitRecordModel():
return $default(_that.id,_that.place,_that.level,_that.source,_that.updatedAt,_that.date,_that.removed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String place,  String level,  String source,  String updatedAt,  String? date,  bool? removed)?  $default,) {final _that = this;
switch (_that) {
case _VisitRecordModel() when $default != null:
return $default(_that.id,_that.place,_that.level,_that.source,_that.updatedAt,_that.date,_that.removed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VisitRecordModel extends VisitRecordModel {
  const _VisitRecordModel({required this.id, required this.place, required this.level, required this.source, required this.updatedAt, this.date, this.removed}): super._();
  factory _VisitRecordModel.fromJson(Map<String, dynamic> json) => _$VisitRecordModelFromJson(json);

@override final  String id;
@override final  String place;
@override final  String level;
@override final  String source;
@override final  String updatedAt;
@override final  String? date;
@override final  bool? removed;

/// Create a copy of VisitRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitRecordModelCopyWith<_VisitRecordModel> get copyWith => __$VisitRecordModelCopyWithImpl<_VisitRecordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitRecordModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitRecordModel&&(identical(other.id, id) || other.id == id)&&(identical(other.place, place) || other.place == place)&&(identical(other.level, level) || other.level == level)&&(identical(other.source, source) || other.source == source)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.date, date) || other.date == date)&&(identical(other.removed, removed) || other.removed == removed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,place,level,source,updatedAt,date,removed);
}

@override
String toString() {
    return 'VisitRecordModel(id: $id, place: $place, level: $level, source: $source, updatedAt: $updatedAt, date: $date, removed: $removed)';
}


}

/// @nodoc
abstract mixin class _$VisitRecordModelCopyWith<$Res> implements $VisitRecordModelCopyWith<$Res> {
  factory _$VisitRecordModelCopyWith(_VisitRecordModel value, $Res Function(_VisitRecordModel) _then) = __$VisitRecordModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String place, String level, String source, String updatedAt, String? date, bool? removed
});




}
/// @nodoc
class __$VisitRecordModelCopyWithImpl<$Res>
    implements _$VisitRecordModelCopyWith<$Res> {
  __$VisitRecordModelCopyWithImpl(this._self, this._then);

  final _VisitRecordModel _self;
  final $Res Function(_VisitRecordModel) _then;

/// Create a copy of VisitRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? place = null,Object? level = null,Object? source = null,Object? updatedAt = null,Object? date = freezed,Object? removed = freezed,}) {
  return _then(_VisitRecordModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,removed: freezed == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
