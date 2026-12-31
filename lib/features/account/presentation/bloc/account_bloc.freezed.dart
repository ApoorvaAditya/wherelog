// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountEvent()';
}


}

/// @nodoc
class $AccountEventCopyWith<$Res>  {
$AccountEventCopyWith(AccountEvent _, $Res Function(AccountEvent) __);
}


/// Adds pattern-matching-related methods to [AccountEvent].
extension AccountEventPatterns on AccountEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountStarted value)?  started,TResult Function( AccountSignInRequested value)?  signInRequested,TResult Function( AccountSignUpRequested value)?  signUpRequested,TResult Function( AccountResetRequested value)?  resetRequested,TResult Function( AccountSignOutRequested value)?  signOutRequested,TResult Function( AccountAuthChanged value)?  authChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountStarted() when started != null:
return started(_that);case AccountSignInRequested() when signInRequested != null:
return signInRequested(_that);case AccountSignUpRequested() when signUpRequested != null:
return signUpRequested(_that);case AccountResetRequested() when resetRequested != null:
return resetRequested(_that);case AccountSignOutRequested() when signOutRequested != null:
return signOutRequested(_that);case AccountAuthChanged() when authChanged != null:
return authChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountStarted value)  started,required TResult Function( AccountSignInRequested value)  signInRequested,required TResult Function( AccountSignUpRequested value)  signUpRequested,required TResult Function( AccountResetRequested value)  resetRequested,required TResult Function( AccountSignOutRequested value)  signOutRequested,required TResult Function( AccountAuthChanged value)  authChanged,}){
final _that = this;
switch (_that) {
case AccountStarted():
return started(_that);case AccountSignInRequested():
return signInRequested(_that);case AccountSignUpRequested():
return signUpRequested(_that);case AccountResetRequested():
return resetRequested(_that);case AccountSignOutRequested():
return signOutRequested(_that);case AccountAuthChanged():
return authChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountStarted value)?  started,TResult? Function( AccountSignInRequested value)?  signInRequested,TResult? Function( AccountSignUpRequested value)?  signUpRequested,TResult? Function( AccountResetRequested value)?  resetRequested,TResult? Function( AccountSignOutRequested value)?  signOutRequested,TResult? Function( AccountAuthChanged value)?  authChanged,}){
final _that = this;
switch (_that) {
case AccountStarted() when started != null:
return started(_that);case AccountSignInRequested() when signInRequested != null:
return signInRequested(_that);case AccountSignUpRequested() when signUpRequested != null:
return signUpRequested(_that);case AccountResetRequested() when resetRequested != null:
return resetRequested(_that);case AccountSignOutRequested() when signOutRequested != null:
return signOutRequested(_that);case AccountAuthChanged() when authChanged != null:
return authChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( AuthEmail email,  AuthPassword password)?  signInRequested,TResult Function( AuthEmail email,  AuthPassword password)?  signUpRequested,TResult Function( AuthEmail email)?  resetRequested,TResult Function()?  signOutRequested,TResult Function( AuthState auth)?  authChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountStarted() when started != null:
return started();case AccountSignInRequested() when signInRequested != null:
return signInRequested(_that.email,_that.password);case AccountSignUpRequested() when signUpRequested != null:
return signUpRequested(_that.email,_that.password);case AccountResetRequested() when resetRequested != null:
return resetRequested(_that.email);case AccountSignOutRequested() when signOutRequested != null:
return signOutRequested();case AccountAuthChanged() when authChanged != null:
return authChanged(_that.auth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( AuthEmail email,  AuthPassword password)  signInRequested,required TResult Function( AuthEmail email,  AuthPassword password)  signUpRequested,required TResult Function( AuthEmail email)  resetRequested,required TResult Function()  signOutRequested,required TResult Function( AuthState auth)  authChanged,}) {final _that = this;
switch (_that) {
case AccountStarted():
return started();case AccountSignInRequested():
return signInRequested(_that.email,_that.password);case AccountSignUpRequested():
return signUpRequested(_that.email,_that.password);case AccountResetRequested():
return resetRequested(_that.email);case AccountSignOutRequested():
return signOutRequested();case AccountAuthChanged():
return authChanged(_that.auth);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( AuthEmail email,  AuthPassword password)?  signInRequested,TResult? Function( AuthEmail email,  AuthPassword password)?  signUpRequested,TResult? Function( AuthEmail email)?  resetRequested,TResult? Function()?  signOutRequested,TResult? Function( AuthState auth)?  authChanged,}) {final _that = this;
switch (_that) {
case AccountStarted() when started != null:
return started();case AccountSignInRequested() when signInRequested != null:
return signInRequested(_that.email,_that.password);case AccountSignUpRequested() when signUpRequested != null:
return signUpRequested(_that.email,_that.password);case AccountResetRequested() when resetRequested != null:
return resetRequested(_that.email);case AccountSignOutRequested() when signOutRequested != null:
return signOutRequested();case AccountAuthChanged() when authChanged != null:
return authChanged(_that.auth);case _:
  return null;

}
}

}

/// @nodoc


class AccountStarted implements AccountEvent {
  const AccountStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountEvent.started()';
}


}




/// @nodoc


class AccountSignInRequested implements AccountEvent {
  const AccountSignInRequested(this.email, this.password);
  

 final  AuthEmail email;
 final  AuthPassword password;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSignInRequestedCopyWith<AccountSignInRequested> get copyWith => _$AccountSignInRequestedCopyWithImpl<AccountSignInRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSignInRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,password);
}

@override
String toString() {
    return 'AccountEvent.signInRequested(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $AccountSignInRequestedCopyWith<$Res> implements $AccountEventCopyWith<$Res> {
  factory $AccountSignInRequestedCopyWith(AccountSignInRequested value, $Res Function(AccountSignInRequested) _then) = _$AccountSignInRequestedCopyWithImpl;
@useResult
$Res call({
 AuthEmail email, AuthPassword password
});




}
/// @nodoc
class _$AccountSignInRequestedCopyWithImpl<$Res>
    implements $AccountSignInRequestedCopyWith<$Res> {
  _$AccountSignInRequestedCopyWithImpl(this._self, this._then);

  final AccountSignInRequested _self;
  final $Res Function(AccountSignInRequested) _then;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(AccountSignInRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as AuthPassword,
  ));
}


}

/// @nodoc


class AccountSignUpRequested implements AccountEvent {
  const AccountSignUpRequested(this.email, this.password);
  

 final  AuthEmail email;
 final  AuthPassword password;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSignUpRequestedCopyWith<AccountSignUpRequested> get copyWith => _$AccountSignUpRequestedCopyWithImpl<AccountSignUpRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSignUpRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,password);
}

@override
String toString() {
    return 'AccountEvent.signUpRequested(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $AccountSignUpRequestedCopyWith<$Res> implements $AccountEventCopyWith<$Res> {
  factory $AccountSignUpRequestedCopyWith(AccountSignUpRequested value, $Res Function(AccountSignUpRequested) _then) = _$AccountSignUpRequestedCopyWithImpl;
@useResult
$Res call({
 AuthEmail email, AuthPassword password
});




}
/// @nodoc
class _$AccountSignUpRequestedCopyWithImpl<$Res>
    implements $AccountSignUpRequestedCopyWith<$Res> {
  _$AccountSignUpRequestedCopyWithImpl(this._self, this._then);

  final AccountSignUpRequested _self;
  final $Res Function(AccountSignUpRequested) _then;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(AccountSignUpRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as AuthPassword,
  ));
}


}

/// @nodoc


class AccountResetRequested implements AccountEvent {
  const AccountResetRequested(this.email);
  

 final  AuthEmail email;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountResetRequestedCopyWith<AccountResetRequested> get copyWith => _$AccountResetRequestedCopyWithImpl<AccountResetRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountResetRequested&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AccountEvent.resetRequested(email: $email)';
}


}

/// @nodoc
abstract mixin class $AccountResetRequestedCopyWith<$Res> implements $AccountEventCopyWith<$Res> {
  factory $AccountResetRequestedCopyWith(AccountResetRequested value, $Res Function(AccountResetRequested) _then) = _$AccountResetRequestedCopyWithImpl;
@useResult
$Res call({
 AuthEmail email
});




}
/// @nodoc
class _$AccountResetRequestedCopyWithImpl<$Res>
    implements $AccountResetRequestedCopyWith<$Res> {
  _$AccountResetRequestedCopyWithImpl(this._self, this._then);

  final AccountResetRequested _self;
  final $Res Function(AccountResetRequested) _then;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(AccountResetRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,
  ));
}


}

/// @nodoc


class AccountSignOutRequested implements AccountEvent {
  const AccountSignOutRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSignOutRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountEvent.signOutRequested()';
}


}




/// @nodoc


class AccountAuthChanged implements AccountEvent {
  const AccountAuthChanged(this.auth);
  

 final  AuthState auth;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountAuthChangedCopyWith<AccountAuthChanged> get copyWith => _$AccountAuthChangedCopyWithImpl<AccountAuthChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountAuthChanged&&(identical(other.auth, auth) || other.auth == auth));
}


@override
int get hashCode {
    return Object.hash(runtimeType,auth);
}

@override
String toString() {
    return 'AccountEvent.authChanged(auth: $auth)';
}


}

/// @nodoc
abstract mixin class $AccountAuthChangedCopyWith<$Res> implements $AccountEventCopyWith<$Res> {
  factory $AccountAuthChangedCopyWith(AccountAuthChanged value, $Res Function(AccountAuthChanged) _then) = _$AccountAuthChangedCopyWithImpl;
@useResult
$Res call({
 AuthState auth
});


$AuthStateCopyWith<$Res> get auth;

}
/// @nodoc
class _$AccountAuthChangedCopyWithImpl<$Res>
    implements $AccountAuthChangedCopyWith<$Res> {
  _$AccountAuthChangedCopyWithImpl(this._self, this._then);

  final AccountAuthChanged _self;
  final $Res Function(AccountAuthChanged) _then;

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? auth = null,}) {
  return _then(AccountAuthChanged(
null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as AuthState,
  ));
}

/// Create a copy of AccountEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthStateCopyWith<$Res> get auth {
  
  return $AuthStateCopyWith<$Res>(_self.auth, (value) {
    return _then(_self.copyWith(auth: value));
  });
}
}

/// @nodoc
mixin _$AccountNotice {

 AuthEmail get email;
/// Create a copy of AccountNotice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountNoticeCopyWith<AccountNotice> get copyWith => _$AccountNoticeCopyWithImpl<AccountNotice>(this as AccountNotice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountNotice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountNotice&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as AccountNotice;
  return Object.hash(runtimeType,_this.email);
}

@override
String toString() {
  final _this = this as AccountNotice;
  return 'AccountNotice(email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $AccountNoticeCopyWith<$Res>  {
  factory $AccountNoticeCopyWith(AccountNotice value, $Res Function(AccountNotice) _then) = _$AccountNoticeCopyWithImpl;
@useResult
$Res call({
 AuthEmail email
});




}
/// @nodoc
class _$AccountNoticeCopyWithImpl<$Res>
    implements $AccountNoticeCopyWith<$Res> {
  _$AccountNoticeCopyWithImpl(this._self, this._then);

  final AccountNotice _self;
  final $Res Function(AccountNotice) _then;

/// Create a copy of AccountNotice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountNotice].
extension AccountNoticePatterns on AccountNotice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountConfirmationSent value)?  confirmationSent,TResult Function( AccountResetSent value)?  resetSent,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountConfirmationSent() when confirmationSent != null:
return confirmationSent(_that);case AccountResetSent() when resetSent != null:
return resetSent(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountConfirmationSent value)  confirmationSent,required TResult Function( AccountResetSent value)  resetSent,}){
final _that = this;
switch (_that) {
case AccountConfirmationSent():
return confirmationSent(_that);case AccountResetSent():
return resetSent(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountConfirmationSent value)?  confirmationSent,TResult? Function( AccountResetSent value)?  resetSent,}){
final _that = this;
switch (_that) {
case AccountConfirmationSent() when confirmationSent != null:
return confirmationSent(_that);case AccountResetSent() when resetSent != null:
return resetSent(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AuthEmail email)?  confirmationSent,TResult Function( AuthEmail email)?  resetSent,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountConfirmationSent() when confirmationSent != null:
return confirmationSent(_that.email);case AccountResetSent() when resetSent != null:
return resetSent(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AuthEmail email)  confirmationSent,required TResult Function( AuthEmail email)  resetSent,}) {final _that = this;
switch (_that) {
case AccountConfirmationSent():
return confirmationSent(_that.email);case AccountResetSent():
return resetSent(_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AuthEmail email)?  confirmationSent,TResult? Function( AuthEmail email)?  resetSent,}) {final _that = this;
switch (_that) {
case AccountConfirmationSent() when confirmationSent != null:
return confirmationSent(_that.email);case AccountResetSent() when resetSent != null:
return resetSent(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class AccountConfirmationSent implements AccountNotice {
  const AccountConfirmationSent(this.email);
  

@override final  AuthEmail email;

/// Create a copy of AccountNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountConfirmationSentCopyWith<AccountConfirmationSent> get copyWith => _$AccountConfirmationSentCopyWithImpl<AccountConfirmationSent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountConfirmationSent&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AccountNotice.confirmationSent(email: $email)';
}


}

/// @nodoc
abstract mixin class $AccountConfirmationSentCopyWith<$Res> implements $AccountNoticeCopyWith<$Res> {
  factory $AccountConfirmationSentCopyWith(AccountConfirmationSent value, $Res Function(AccountConfirmationSent) _then) = _$AccountConfirmationSentCopyWithImpl;
@override @useResult
$Res call({
 AuthEmail email
});




}
/// @nodoc
class _$AccountConfirmationSentCopyWithImpl<$Res>
    implements $AccountConfirmationSentCopyWith<$Res> {
  _$AccountConfirmationSentCopyWithImpl(this._self, this._then);

  final AccountConfirmationSent _self;
  final $Res Function(AccountConfirmationSent) _then;

/// Create a copy of AccountNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(AccountConfirmationSent(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,
  ));
}


}

/// @nodoc


class AccountResetSent implements AccountNotice {
  const AccountResetSent(this.email);
  

@override final  AuthEmail email;

/// Create a copy of AccountNotice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountResetSentCopyWith<AccountResetSent> get copyWith => _$AccountResetSentCopyWithImpl<AccountResetSent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountResetSent&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AccountNotice.resetSent(email: $email)';
}


}

/// @nodoc
abstract mixin class $AccountResetSentCopyWith<$Res> implements $AccountNoticeCopyWith<$Res> {
  factory $AccountResetSentCopyWith(AccountResetSent value, $Res Function(AccountResetSent) _then) = _$AccountResetSentCopyWithImpl;
@override @useResult
$Res call({
 AuthEmail email
});




}
/// @nodoc
class _$AccountResetSentCopyWithImpl<$Res>
    implements $AccountResetSentCopyWith<$Res> {
  _$AccountResetSentCopyWithImpl(this._self, this._then);

  final AccountResetSent _self;
  final $Res Function(AccountResetSent) _then;

/// Create a copy of AccountNotice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(AccountResetSent(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as AuthEmail,
  ));
}


}

/// @nodoc
mixin _$AccountState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountState()';
}


}

/// @nodoc
class $AccountStateCopyWith<$Res>  {
$AccountStateCopyWith(AccountState _, $Res Function(AccountState) __);
}


/// Adds pattern-matching-related methods to [AccountState].
extension AccountStatePatterns on AccountState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccountUnavailable value)?  unavailable,TResult Function( AccountSignedOut value)?  signedOut,TResult Function( AccountSignedIn value)?  signedIn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccountUnavailable() when unavailable != null:
return unavailable(_that);case AccountSignedOut() when signedOut != null:
return signedOut(_that);case AccountSignedIn() when signedIn != null:
return signedIn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccountUnavailable value)  unavailable,required TResult Function( AccountSignedOut value)  signedOut,required TResult Function( AccountSignedIn value)  signedIn,}){
final _that = this;
switch (_that) {
case AccountUnavailable():
return unavailable(_that);case AccountSignedOut():
return signedOut(_that);case AccountSignedIn():
return signedIn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccountUnavailable value)?  unavailable,TResult? Function( AccountSignedOut value)?  signedOut,TResult? Function( AccountSignedIn value)?  signedIn,}){
final _that = this;
switch (_that) {
case AccountUnavailable() when unavailable != null:
return unavailable(_that);case AccountSignedOut() when signedOut != null:
return signedOut(_that);case AccountSignedIn() when signedIn != null:
return signedIn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unavailable,TResult Function( bool busy,  Option<AuthFailure> failure,  Option<AccountNotice> notice)?  signedOut,TResult Function( AuthUser user,  bool busy,  Option<AuthFailure> failure)?  signedIn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccountUnavailable() when unavailable != null:
return unavailable();case AccountSignedOut() when signedOut != null:
return signedOut(_that.busy,_that.failure,_that.notice);case AccountSignedIn() when signedIn != null:
return signedIn(_that.user,_that.busy,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unavailable,required TResult Function( bool busy,  Option<AuthFailure> failure,  Option<AccountNotice> notice)  signedOut,required TResult Function( AuthUser user,  bool busy,  Option<AuthFailure> failure)  signedIn,}) {final _that = this;
switch (_that) {
case AccountUnavailable():
return unavailable();case AccountSignedOut():
return signedOut(_that.busy,_that.failure,_that.notice);case AccountSignedIn():
return signedIn(_that.user,_that.busy,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unavailable,TResult? Function( bool busy,  Option<AuthFailure> failure,  Option<AccountNotice> notice)?  signedOut,TResult? Function( AuthUser user,  bool busy,  Option<AuthFailure> failure)?  signedIn,}) {final _that = this;
switch (_that) {
case AccountUnavailable() when unavailable != null:
return unavailable();case AccountSignedOut() when signedOut != null:
return signedOut(_that.busy,_that.failure,_that.notice);case AccountSignedIn() when signedIn != null:
return signedIn(_that.user,_that.busy,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AccountUnavailable implements AccountState {
  const AccountUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountState.unavailable()';
}


}




/// @nodoc


class AccountSignedOut implements AccountState {
  const AccountSignedOut({required this.busy, required this.failure, required this.notice});
  

 final  bool busy;
 final  Option<AuthFailure> failure;
 final  Option<AccountNotice> notice;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSignedOutCopyWith<AccountSignedOut> get copyWith => _$AccountSignedOutCopyWithImpl<AccountSignedOut>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSignedOut&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,busy,failure,notice);
}

@override
String toString() {
    return 'AccountState.signedOut(busy: $busy, failure: $failure, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $AccountSignedOutCopyWith<$Res> implements $AccountStateCopyWith<$Res> {
  factory $AccountSignedOutCopyWith(AccountSignedOut value, $Res Function(AccountSignedOut) _then) = _$AccountSignedOutCopyWithImpl;
@useResult
$Res call({
 bool busy, Option<AuthFailure> failure, Option<AccountNotice> notice
});




}
/// @nodoc
class _$AccountSignedOutCopyWithImpl<$Res>
    implements $AccountSignedOutCopyWith<$Res> {
  _$AccountSignedOutCopyWithImpl(this._self, this._then);

  final AccountSignedOut _self;
  final $Res Function(AccountSignedOut) _then;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? failure = null,Object? notice = null,}) {
  return _then(AccountSignedOut(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<AuthFailure>,notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as Option<AccountNotice>,
  ));
}


}

/// @nodoc


class AccountSignedIn implements AccountState {
  const AccountSignedIn({required this.user, required this.busy, required this.failure});
  

 final  AuthUser user;
 final  bool busy;
 final  Option<AuthFailure> failure;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSignedInCopyWith<AccountSignedIn> get copyWith => _$AccountSignedInCopyWithImpl<AccountSignedIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSignedIn&&(identical(other.user, user) || other.user == user)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,busy,failure);
}

@override
String toString() {
    return 'AccountState.signedIn(user: $user, busy: $busy, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AccountSignedInCopyWith<$Res> implements $AccountStateCopyWith<$Res> {
  factory $AccountSignedInCopyWith(AccountSignedIn value, $Res Function(AccountSignedIn) _then) = _$AccountSignedInCopyWithImpl;
@useResult
$Res call({
 AuthUser user, bool busy, Option<AuthFailure> failure
});


$AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$AccountSignedInCopyWithImpl<$Res>
    implements $AccountSignedInCopyWith<$Res> {
  _$AccountSignedInCopyWithImpl(this._self, this._then);

  final AccountSignedIn _self;
  final $Res Function(AccountSignedIn) _then;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? busy = null,Object? failure = null,}) {
  return _then(AccountSignedIn(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<AuthFailure>,
  ));
}

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
