// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_milestones.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MilestoneGoal {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MilestoneGoal);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MilestoneGoal()';
}


}




/// Adds pattern-matching-related methods to [MilestoneGoal].
extension MilestoneGoalPatterns on MilestoneGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CountriesGoal value)?  countries,TResult Function( ContinentsGoal value)?  continents,TResult Function( UsStatesGoal value)?  usStates,TResult Function( StateGroupGoal value)?  stateGroup,TResult Function( UsCountiesGoal value)?  usCounties,TResult Function( EveryCountyOfAStateGoal value)?  everyCountyOfAState,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CountriesGoal() when countries != null:
return countries(_that);case ContinentsGoal() when continents != null:
return continents(_that);case UsStatesGoal() when usStates != null:
return usStates(_that);case StateGroupGoal() when stateGroup != null:
return stateGroup(_that);case UsCountiesGoal() when usCounties != null:
return usCounties(_that);case EveryCountyOfAStateGoal() when everyCountyOfAState != null:
return everyCountyOfAState(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CountriesGoal value)  countries,required TResult Function( ContinentsGoal value)  continents,required TResult Function( UsStatesGoal value)  usStates,required TResult Function( StateGroupGoal value)  stateGroup,required TResult Function( UsCountiesGoal value)  usCounties,required TResult Function( EveryCountyOfAStateGoal value)  everyCountyOfAState,}){
final _that = this;
switch (_that) {
case CountriesGoal():
return countries(_that);case ContinentsGoal():
return continents(_that);case UsStatesGoal():
return usStates(_that);case StateGroupGoal():
return stateGroup(_that);case UsCountiesGoal():
return usCounties(_that);case EveryCountyOfAStateGoal():
return everyCountyOfAState(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CountriesGoal value)?  countries,TResult? Function( ContinentsGoal value)?  continents,TResult? Function( UsStatesGoal value)?  usStates,TResult? Function( StateGroupGoal value)?  stateGroup,TResult? Function( UsCountiesGoal value)?  usCounties,TResult? Function( EveryCountyOfAStateGoal value)?  everyCountyOfAState,}){
final _that = this;
switch (_that) {
case CountriesGoal() when countries != null:
return countries(_that);case ContinentsGoal() when continents != null:
return continents(_that);case UsStatesGoal() when usStates != null:
return usStates(_that);case StateGroupGoal() when stateGroup != null:
return stateGroup(_that);case UsCountiesGoal() when usCounties != null:
return usCounties(_that);case EveryCountyOfAStateGoal() when everyCountyOfAState != null:
return everyCountyOfAState(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int count)?  countries,TResult Function( int count)?  continents,TResult Function( int count)?  usStates,TResult Function( StateGroup group)?  stateGroup,TResult Function( int count)?  usCounties,TResult Function()?  everyCountyOfAState,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CountriesGoal() when countries != null:
return countries(_that.count);case ContinentsGoal() when continents != null:
return continents(_that.count);case UsStatesGoal() when usStates != null:
return usStates(_that.count);case StateGroupGoal() when stateGroup != null:
return stateGroup(_that.group);case UsCountiesGoal() when usCounties != null:
return usCounties(_that.count);case EveryCountyOfAStateGoal() when everyCountyOfAState != null:
return everyCountyOfAState();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int count)  countries,required TResult Function( int count)  continents,required TResult Function( int count)  usStates,required TResult Function( StateGroup group)  stateGroup,required TResult Function( int count)  usCounties,required TResult Function()  everyCountyOfAState,}) {final _that = this;
switch (_that) {
case CountriesGoal():
return countries(_that.count);case ContinentsGoal():
return continents(_that.count);case UsStatesGoal():
return usStates(_that.count);case StateGroupGoal():
return stateGroup(_that.group);case UsCountiesGoal():
return usCounties(_that.count);case EveryCountyOfAStateGoal():
return everyCountyOfAState();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int count)?  countries,TResult? Function( int count)?  continents,TResult? Function( int count)?  usStates,TResult? Function( StateGroup group)?  stateGroup,TResult? Function( int count)?  usCounties,TResult? Function()?  everyCountyOfAState,}) {final _that = this;
switch (_that) {
case CountriesGoal() when countries != null:
return countries(_that.count);case ContinentsGoal() when continents != null:
return continents(_that.count);case UsStatesGoal() when usStates != null:
return usStates(_that.count);case StateGroupGoal() when stateGroup != null:
return stateGroup(_that.group);case UsCountiesGoal() when usCounties != null:
return usCounties(_that.count);case EveryCountyOfAStateGoal() when everyCountyOfAState != null:
return everyCountyOfAState();case _:
  return null;

}
}

}

/// @nodoc


class CountriesGoal implements MilestoneGoal {
  const CountriesGoal(this.count);
  

 final  int count;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountriesGoal&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'MilestoneGoal.countries(count: $count)';
}


}




/// @nodoc


class ContinentsGoal implements MilestoneGoal {
  const ContinentsGoal(this.count);
  

 final  int count;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ContinentsGoal&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'MilestoneGoal.continents(count: $count)';
}


}




/// @nodoc


class UsStatesGoal implements MilestoneGoal {
  const UsStatesGoal(this.count);
  

 final  int count;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsStatesGoal&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'MilestoneGoal.usStates(count: $count)';
}


}




/// @nodoc


class StateGroupGoal implements MilestoneGoal {
  const StateGroupGoal(this.group);
  

 final  StateGroup group;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StateGroupGoal&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group);
}

@override
String toString() {
    return 'MilestoneGoal.stateGroup(group: $group)';
}


}




/// @nodoc


class UsCountiesGoal implements MilestoneGoal {
  const UsCountiesGoal(this.count);
  

 final  int count;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsCountiesGoal&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'MilestoneGoal.usCounties(count: $count)';
}


}




/// @nodoc


class EveryCountyOfAStateGoal implements MilestoneGoal {
  const EveryCountyOfAStateGoal();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EveryCountyOfAStateGoal);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MilestoneGoal.everyCountyOfAState()';
}


}




/// @nodoc
mixin _$Milestone {

 MilestoneGoal get goal; int get have; int get need;



@override
bool operator ==(Object other) {
  final _this = this as Milestone;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Milestone&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.have, _this.have) || other.have == _this.have)&&(identical(other.need, _this.need) || other.need == _this.need));
}


@override
int get hashCode {
  final _this = this as Milestone;
  return Object.hash(runtimeType,_this.goal,_this.have,_this.need);
}

@override
String toString() {
  final _this = this as Milestone;
  return 'Milestone(goal: ${_this.goal}, have: ${_this.have}, need: ${_this.need})';
}


}





/// @nodoc


class _Milestone extends Milestone {
  const _Milestone({required this.goal, required this.have, required this.need}): super._();
  

@override final  MilestoneGoal goal;
@override final  int have;
@override final  int need;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Milestone&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.have, have) || other.have == have)&&(identical(other.need, need) || other.need == need));
}


@override
int get hashCode {
    return Object.hash(runtimeType,goal,have,need);
}

@override
String toString() {
    return 'Milestone._internal(goal: $goal, have: $have, need: $need)';
}


}




// dart format on
