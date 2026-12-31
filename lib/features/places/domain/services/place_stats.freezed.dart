// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlaceTally {

 PlaceKind get kind; int get visited; int get notCounted; Option<int> get total;



@override
bool operator ==(Object other) {
  final _this = this as PlaceTally;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceTally&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.visited, _this.visited) || other.visited == _this.visited)&&(identical(other.notCounted, _this.notCounted) || other.notCounted == _this.notCounted)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as PlaceTally;
  return Object.hash(runtimeType,_this.kind,_this.visited,_this.notCounted,_this.total);
}

@override
String toString() {
  final _this = this as PlaceTally;
  return 'PlaceTally(kind: ${_this.kind}, visited: ${_this.visited}, notCounted: ${_this.notCounted}, total: ${_this.total})';
}


}





/// @nodoc


class _PlaceTally extends PlaceTally {
  const _PlaceTally({required this.kind, required this.visited, required this.notCounted, required this.total}): super._();
  

@override final  PlaceKind kind;
@override final  int visited;
@override final  int notCounted;
@override final  Option<int> total;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceTally&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.visited, visited) || other.visited == visited)&&(identical(other.notCounted, notCounted) || other.notCounted == notCounted)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,visited,notCounted,total);
}

@override
String toString() {
    return 'PlaceTally._internal(kind: $kind, visited: $visited, notCounted: $notCounted, total: $total)';
}


}




// dart format on
