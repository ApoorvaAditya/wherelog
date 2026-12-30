// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_visits.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncReport {

 int get pulled; int get pushed; PlaceLog get log;
/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncReportCopyWith<SyncReport> get copyWith => _$SyncReportCopyWithImpl<SyncReport>(this as SyncReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncReport&&(identical(other.pulled, _this.pulled) || other.pulled == _this.pulled)&&(identical(other.pushed, _this.pushed) || other.pushed == _this.pushed)&&(identical(other.log, _this.log) || other.log == _this.log));
}


@override
int get hashCode {
  final _this = this as SyncReport;
  return Object.hash(runtimeType,_this.pulled,_this.pushed,_this.log);
}

@override
String toString() {
  final _this = this as SyncReport;
  return 'SyncReport(pulled: ${_this.pulled}, pushed: ${_this.pushed}, log: ${_this.log})';
}


}

/// @nodoc
abstract mixin class $SyncReportCopyWith<$Res>  {
  factory $SyncReportCopyWith(SyncReport value, $Res Function(SyncReport) _then) = _$SyncReportCopyWithImpl;
@useResult
$Res call({
 int pulled, int pushed, PlaceLog log
});




}
/// @nodoc
class _$SyncReportCopyWithImpl<$Res>
    implements $SyncReportCopyWith<$Res> {
  _$SyncReportCopyWithImpl(this._self, this._then);

  final SyncReport _self;
  final $Res Function(SyncReport) _then;

/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pulled = null,Object? pushed = null,Object? log = null,}) {
  return _then(SyncReport(
pulled: null == pulled ? _self.pulled : pulled // ignore: cast_nullable_to_non_nullable
as int,pushed: null == pushed ? _self.pushed : pushed // ignore: cast_nullable_to_non_nullable
as int,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as PlaceLog,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncReport].
extension SyncReportPatterns on SyncReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncReport value)  $default,){
final _that = this;
switch (_that) {
case _SyncReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncReport value)?  $default,){
final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pulled,  int pushed,  PlaceLog log)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
return $default(_that.pulled,_that.pushed,_that.log);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pulled,  int pushed,  PlaceLog log)  $default,) {final _that = this;
switch (_that) {
case _SyncReport():
return $default(_that.pulled,_that.pushed,_that.log);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pulled,  int pushed,  PlaceLog log)?  $default,) {final _that = this;
switch (_that) {
case _SyncReport() when $default != null:
return $default(_that.pulled,_that.pushed,_that.log);case _:
  return null;

}
}

}

/// @nodoc


class _SyncReport implements SyncReport {
  const _SyncReport({required this.pulled, required this.pushed, required this.log});
  

@override final  int pulled;
@override final  int pushed;
@override final  PlaceLog log;

/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncReportCopyWith<_SyncReport> get copyWith => __$SyncReportCopyWithImpl<_SyncReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncReport&&(identical(other.pulled, pulled) || other.pulled == pulled)&&(identical(other.pushed, pushed) || other.pushed == pushed)&&(identical(other.log, log) || other.log == log));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pulled,pushed,log);
}

@override
String toString() {
    return 'SyncReport(pulled: $pulled, pushed: $pushed, log: $log)';
}


}

/// @nodoc
abstract mixin class _$SyncReportCopyWith<$Res> implements $SyncReportCopyWith<$Res> {
  factory _$SyncReportCopyWith(_SyncReport value, $Res Function(_SyncReport) _then) = __$SyncReportCopyWithImpl;
@override @useResult
$Res call({
 int pulled, int pushed, PlaceLog log
});




}
/// @nodoc
class __$SyncReportCopyWithImpl<$Res>
    implements _$SyncReportCopyWith<$Res> {
  __$SyncReportCopyWithImpl(this._self, this._then);

  final _SyncReport _self;
  final $Res Function(_SyncReport) _then;

/// Create a copy of SyncReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pulled = null,Object? pushed = null,Object? log = null,}) {
  return _then(_SyncReport(
pulled: null == pulled ? _self.pulled : pulled // ignore: cast_nullable_to_non_nullable
as int,pushed: null == pushed ? _self.pushed : pushed // ignore: cast_nullable_to_non_nullable
as int,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as PlaceLog,
  ));
}


}

// dart format on
