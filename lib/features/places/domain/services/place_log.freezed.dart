// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaceLog {

 Map<PlaceRef, VisitLevel> get own; Map<PlaceRef, VisitLevel> get rolledUp;



@override
bool operator ==(Object other) {
  final _this = this as PlaceLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceLog&&const DeepCollectionEquality().equals(other.own, _this.own)&&const DeepCollectionEquality().equals(other.rolledUp, _this.rolledUp));
}


@override
int get hashCode {
  final _this = this as PlaceLog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.own),const DeepCollectionEquality().hash(_this.rolledUp));
}

@override
String toString() {
  final _this = this as PlaceLog;
  return 'PlaceLog(own: ${_this.own}, rolledUp: ${_this.rolledUp})';
}


}





/// @nodoc


class _PlaceLog extends PlaceLog {
  const _PlaceLog({required  Map<PlaceRef, VisitLevel> own, required  Map<PlaceRef, VisitLevel> rolledUp}): _own = own,_rolledUp = rolledUp,super._();
  

 final  Map<PlaceRef, VisitLevel> _own;
@override Map<PlaceRef, VisitLevel> get own {
  if (_own is EqualUnmodifiableMapView) return _own;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_own);
}

 final  Map<PlaceRef, VisitLevel> _rolledUp;
@override Map<PlaceRef, VisitLevel> get rolledUp {
  if (_rolledUp is EqualUnmodifiableMapView) return _rolledUp;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rolledUp);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceLog&&const DeepCollectionEquality().equals(other.own, _own)&&const DeepCollectionEquality().equals(other.rolledUp, _rolledUp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_own),const DeepCollectionEquality().hash(_rolledUp));
}

@override
String toString() {
    return 'PlaceLog._internal(own: $own, rolledUp: $rolledUp)';
}


}




// dart format on
