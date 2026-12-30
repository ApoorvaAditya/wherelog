// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share_print.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SharePrintParams {

 ShareImage get image; ShareAnchor get anchor;
/// Create a copy of SharePrintParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharePrintParamsCopyWith<SharePrintParams> get copyWith => _$SharePrintParamsCopyWithImpl<SharePrintParams>(this as SharePrintParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SharePrintParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharePrintParams&&(identical(other.image, _this.image) || other.image == _this.image)&&(identical(other.anchor, _this.anchor) || other.anchor == _this.anchor));
}


@override
int get hashCode {
  final _this = this as SharePrintParams;
  return Object.hash(runtimeType,_this.image,_this.anchor);
}

@override
String toString() {
  final _this = this as SharePrintParams;
  return 'SharePrintParams(image: ${_this.image}, anchor: ${_this.anchor})';
}


}

/// @nodoc
abstract mixin class $SharePrintParamsCopyWith<$Res>  {
  factory $SharePrintParamsCopyWith(SharePrintParams value, $Res Function(SharePrintParams) _then) = _$SharePrintParamsCopyWithImpl;
@useResult
$Res call({
 ShareImage image, ShareAnchor anchor
});




}
/// @nodoc
class _$SharePrintParamsCopyWithImpl<$Res>
    implements $SharePrintParamsCopyWith<$Res> {
  _$SharePrintParamsCopyWithImpl(this._self, this._then);

  final SharePrintParams _self;
  final $Res Function(SharePrintParams) _then;

/// Create a copy of SharePrintParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image = null,Object? anchor = null,}) {
  return _then(SharePrintParams(
null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ShareImage,null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as ShareAnchor,
  ));
}

}


/// Adds pattern-matching-related methods to [SharePrintParams].
extension SharePrintParamsPatterns on SharePrintParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharePrintParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharePrintParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharePrintParams value)  $default,){
final _that = this;
switch (_that) {
case _SharePrintParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharePrintParams value)?  $default,){
final _that = this;
switch (_that) {
case _SharePrintParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ShareImage image,  ShareAnchor anchor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharePrintParams() when $default != null:
return $default(_that.image,_that.anchor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ShareImage image,  ShareAnchor anchor)  $default,) {final _that = this;
switch (_that) {
case _SharePrintParams():
return $default(_that.image,_that.anchor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ShareImage image,  ShareAnchor anchor)?  $default,) {final _that = this;
switch (_that) {
case _SharePrintParams() when $default != null:
return $default(_that.image,_that.anchor);case _:
  return null;

}
}

}

/// @nodoc


class _SharePrintParams implements SharePrintParams {
  const _SharePrintParams(this.image, this.anchor);
  

@override final  ShareImage image;
@override final  ShareAnchor anchor;

/// Create a copy of SharePrintParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharePrintParamsCopyWith<_SharePrintParams> get copyWith => __$SharePrintParamsCopyWithImpl<_SharePrintParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharePrintParams&&(identical(other.image, image) || other.image == image)&&(identical(other.anchor, anchor) || other.anchor == anchor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,image,anchor);
}

@override
String toString() {
    return 'SharePrintParams(image: $image, anchor: $anchor)';
}


}

/// @nodoc
abstract mixin class _$SharePrintParamsCopyWith<$Res> implements $SharePrintParamsCopyWith<$Res> {
  factory _$SharePrintParamsCopyWith(_SharePrintParams value, $Res Function(_SharePrintParams) _then) = __$SharePrintParamsCopyWithImpl;
@override @useResult
$Res call({
 ShareImage image, ShareAnchor anchor
});




}
/// @nodoc
class __$SharePrintParamsCopyWithImpl<$Res>
    implements _$SharePrintParamsCopyWith<$Res> {
  __$SharePrintParamsCopyWithImpl(this._self, this._then);

  final _SharePrintParams _self;
  final $Res Function(_SharePrintParams) _then;

/// Create a copy of SharePrintParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image = null,Object? anchor = null,}) {
  return _then(_SharePrintParams(
null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ShareImage,null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as ShareAnchor,
  ));
}


}

// dart format on
