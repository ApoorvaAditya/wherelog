// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'print_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PrintEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PrintEvent()';
}


}

/// @nodoc
class $PrintEventCopyWith<$Res>  {
$PrintEventCopyWith(PrintEvent _, $Res Function(PrintEvent) __);
}


/// Adds pattern-matching-related methods to [PrintEvent].
extension PrintEventPatterns on PrintEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PrintShown value)?  shown,TResult Function( PrintShared value)?  shared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PrintShown() when shown != null:
return shown(_that);case PrintShared() when shared != null:
return shared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PrintShown value)  shown,required TResult Function( PrintShared value)  shared,}){
final _that = this;
switch (_that) {
case PrintShown():
return shown(_that);case PrintShared():
return shared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PrintShown value)?  shown,TResult? Function( PrintShared value)?  shared,}){
final _that = this;
switch (_that) {
case PrintShown() when shown != null:
return shown(_that);case PrintShared() when shared != null:
return shared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MapView view)?  shown,TResult Function( Option<ShareImage> image,  ShareAnchor anchor)?  shared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PrintShown() when shown != null:
return shown(_that.view);case PrintShared() when shared != null:
return shared(_that.image,_that.anchor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MapView view)  shown,required TResult Function( Option<ShareImage> image,  ShareAnchor anchor)  shared,}) {final _that = this;
switch (_that) {
case PrintShown():
return shown(_that.view);case PrintShared():
return shared(_that.image,_that.anchor);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MapView view)?  shown,TResult? Function( Option<ShareImage> image,  ShareAnchor anchor)?  shared,}) {final _that = this;
switch (_that) {
case PrintShown() when shown != null:
return shown(_that.view);case PrintShared() when shared != null:
return shared(_that.image,_that.anchor);case _:
  return null;

}
}

}

/// @nodoc


class PrintShown implements PrintEvent {
  const PrintShown(this.view);
  

 final  MapView view;

/// Create a copy of PrintEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintShownCopyWith<PrintShown> get copyWith => _$PrintShownCopyWithImpl<PrintShown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintShown&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view);
}

@override
String toString() {
    return 'PrintEvent.shown(view: $view)';
}


}

/// @nodoc
abstract mixin class $PrintShownCopyWith<$Res> implements $PrintEventCopyWith<$Res> {
  factory $PrintShownCopyWith(PrintShown value, $Res Function(PrintShown) _then) = _$PrintShownCopyWithImpl;
@useResult
$Res call({
 MapView view
});




}
/// @nodoc
class _$PrintShownCopyWithImpl<$Res>
    implements $PrintShownCopyWith<$Res> {
  _$PrintShownCopyWithImpl(this._self, this._then);

  final PrintShown _self;
  final $Res Function(PrintShown) _then;

/// Create a copy of PrintEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(PrintShown(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,
  ));
}


}

/// @nodoc


class PrintShared implements PrintEvent {
  const PrintShared(this.image, this.anchor);
  

 final  Option<ShareImage> image;
 final  ShareAnchor anchor;

/// Create a copy of PrintEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintSharedCopyWith<PrintShared> get copyWith => _$PrintSharedCopyWithImpl<PrintShared>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintShared&&(identical(other.image, image) || other.image == image)&&(identical(other.anchor, anchor) || other.anchor == anchor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,image,anchor);
}

@override
String toString() {
    return 'PrintEvent.shared(image: $image, anchor: $anchor)';
}


}

/// @nodoc
abstract mixin class $PrintSharedCopyWith<$Res> implements $PrintEventCopyWith<$Res> {
  factory $PrintSharedCopyWith(PrintShared value, $Res Function(PrintShared) _then) = _$PrintSharedCopyWithImpl;
@useResult
$Res call({
 Option<ShareImage> image, ShareAnchor anchor
});




}
/// @nodoc
class _$PrintSharedCopyWithImpl<$Res>
    implements $PrintSharedCopyWith<$Res> {
  _$PrintSharedCopyWithImpl(this._self, this._then);

  final PrintShared _self;
  final $Res Function(PrintShared) _then;

/// Create a copy of PrintEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? image = null,Object? anchor = null,}) {
  return _then(PrintShared(
null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as Option<ShareImage>,null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as ShareAnchor,
  ));
}


}

/// @nodoc
mixin _$PrintState {

 MapView get view;
/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintStateCopyWith<PrintState> get copyWith => _$PrintStateCopyWithImpl<PrintState>(this as PrintState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PrintState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintState&&(identical(other.view, _this.view) || other.view == _this.view));
}


@override
int get hashCode {
  final _this = this as PrintState;
  return Object.hash(runtimeType,_this.view);
}

@override
String toString() {
  final _this = this as PrintState;
  return 'PrintState(view: ${_this.view})';
}


}

/// @nodoc
abstract mixin class $PrintStateCopyWith<$Res>  {
  factory $PrintStateCopyWith(PrintState value, $Res Function(PrintState) _then) = _$PrintStateCopyWithImpl;
@useResult
$Res call({
 MapView view
});




}
/// @nodoc
class _$PrintStateCopyWithImpl<$Res>
    implements $PrintStateCopyWith<$Res> {
  _$PrintStateCopyWithImpl(this._self, this._then);

  final PrintState _self;
  final $Res Function(PrintState) _then;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? view = null,}) {
  return _then(_self.copyWith(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintState].
extension PrintStatePatterns on PrintState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PrintLoading value)?  loading,TResult Function( PrintLoaded value)?  loaded,TResult Function( PrintError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PrintLoading() when loading != null:
return loading(_that);case PrintLoaded() when loaded != null:
return loaded(_that);case PrintError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PrintLoading value)  loading,required TResult Function( PrintLoaded value)  loaded,required TResult Function( PrintError value)  error,}){
final _that = this;
switch (_that) {
case PrintLoading():
return loading(_that);case PrintLoaded():
return loaded(_that);case PrintError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PrintLoading value)?  loading,TResult? Function( PrintLoaded value)?  loaded,TResult? Function( PrintError value)?  error,}){
final _that = this;
switch (_that) {
case PrintLoading() when loading != null:
return loading(_that);case PrintLoaded() when loaded != null:
return loaded(_that);case PrintError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MapView view)?  loading,TResult Function( MapView view,  PlaceMap map,  PlaceLog log,  Option<ShareFailure> shareFailure)?  loaded,TResult Function( MapView view,  PlacesLoadFailure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PrintLoading() when loading != null:
return loading(_that.view);case PrintLoaded() when loaded != null:
return loaded(_that.view,_that.map,_that.log,_that.shareFailure);case PrintError() when error != null:
return error(_that.view,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MapView view)  loading,required TResult Function( MapView view,  PlaceMap map,  PlaceLog log,  Option<ShareFailure> shareFailure)  loaded,required TResult Function( MapView view,  PlacesLoadFailure failure)  error,}) {final _that = this;
switch (_that) {
case PrintLoading():
return loading(_that.view);case PrintLoaded():
return loaded(_that.view,_that.map,_that.log,_that.shareFailure);case PrintError():
return error(_that.view,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MapView view)?  loading,TResult? Function( MapView view,  PlaceMap map,  PlaceLog log,  Option<ShareFailure> shareFailure)?  loaded,TResult? Function( MapView view,  PlacesLoadFailure failure)?  error,}) {final _that = this;
switch (_that) {
case PrintLoading() when loading != null:
return loading(_that.view);case PrintLoaded() when loaded != null:
return loaded(_that.view,_that.map,_that.log,_that.shareFailure);case PrintError() when error != null:
return error(_that.view,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PrintLoading implements PrintState {
  const PrintLoading(this.view);
  

@override final  MapView view;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintLoadingCopyWith<PrintLoading> get copyWith => _$PrintLoadingCopyWithImpl<PrintLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintLoading&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view);
}

@override
String toString() {
    return 'PrintState.loading(view: $view)';
}


}

/// @nodoc
abstract mixin class $PrintLoadingCopyWith<$Res> implements $PrintStateCopyWith<$Res> {
  factory $PrintLoadingCopyWith(PrintLoading value, $Res Function(PrintLoading) _then) = _$PrintLoadingCopyWithImpl;
@override @useResult
$Res call({
 MapView view
});




}
/// @nodoc
class _$PrintLoadingCopyWithImpl<$Res>
    implements $PrintLoadingCopyWith<$Res> {
  _$PrintLoadingCopyWithImpl(this._self, this._then);

  final PrintLoading _self;
  final $Res Function(PrintLoading) _then;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,}) {
  return _then(PrintLoading(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,
  ));
}


}

/// @nodoc


class PrintLoaded implements PrintState {
  const PrintLoaded({required this.view, required this.map, required this.log, required this.shareFailure});
  

@override final  MapView view;
 final  PlaceMap map;
 final  PlaceLog log;
 final  Option<ShareFailure> shareFailure;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintLoadedCopyWith<PrintLoaded> get copyWith => _$PrintLoadedCopyWithImpl<PrintLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintLoaded&&(identical(other.view, view) || other.view == view)&&(identical(other.map, map) || other.map == map)&&(identical(other.log, log) || other.log == log)&&(identical(other.shareFailure, shareFailure) || other.shareFailure == shareFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view,map,log,shareFailure);
}

@override
String toString() {
    return 'PrintState.loaded(view: $view, map: $map, log: $log, shareFailure: $shareFailure)';
}


}

/// @nodoc
abstract mixin class $PrintLoadedCopyWith<$Res> implements $PrintStateCopyWith<$Res> {
  factory $PrintLoadedCopyWith(PrintLoaded value, $Res Function(PrintLoaded) _then) = _$PrintLoadedCopyWithImpl;
@override @useResult
$Res call({
 MapView view, PlaceMap map, PlaceLog log, Option<ShareFailure> shareFailure
});


$PlaceMapCopyWith<$Res> get map;

}
/// @nodoc
class _$PrintLoadedCopyWithImpl<$Res>
    implements $PrintLoadedCopyWith<$Res> {
  _$PrintLoadedCopyWithImpl(this._self, this._then);

  final PrintLoaded _self;
  final $Res Function(PrintLoaded) _then;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? map = null,Object? log = null,Object? shareFailure = null,}) {
  return _then(PrintLoaded(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as PlaceMap,log: null == log ? _self.log : log // ignore: cast_nullable_to_non_nullable
as PlaceLog,shareFailure: null == shareFailure ? _self.shareFailure : shareFailure // ignore: cast_nullable_to_non_nullable
as Option<ShareFailure>,
  ));
}

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceMapCopyWith<$Res> get map {
  
  return $PlaceMapCopyWith<$Res>(_self.map, (value) {
    return _then(_self.copyWith(map: value));
  });
}
}

/// @nodoc


class PrintError implements PrintState {
  const PrintError(this.view, this.failure);
  

@override final  MapView view;
 final  PlacesLoadFailure failure;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintErrorCopyWith<PrintError> get copyWith => _$PrintErrorCopyWithImpl<PrintError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintError&&(identical(other.view, view) || other.view == view)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,view,failure);
}

@override
String toString() {
    return 'PrintState.error(view: $view, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PrintErrorCopyWith<$Res> implements $PrintStateCopyWith<$Res> {
  factory $PrintErrorCopyWith(PrintError value, $Res Function(PrintError) _then) = _$PrintErrorCopyWithImpl;
@override @useResult
$Res call({
 MapView view, PlacesLoadFailure failure
});


$PlacesLoadFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PrintErrorCopyWithImpl<$Res>
    implements $PrintErrorCopyWith<$Res> {
  _$PrintErrorCopyWithImpl(this._self, this._then);

  final PrintError _self;
  final $Res Function(PrintError) _then;

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? view = null,Object? failure = null,}) {
  return _then(PrintError(
null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as MapView,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PlacesLoadFailure,
  ));
}

/// Create a copy of PrintState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesLoadFailureCopyWith<$Res> get failure {
  
  return $PlacesLoadFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
