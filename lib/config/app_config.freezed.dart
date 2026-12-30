// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppConfig {

 AppEnvironment get environment; HttpUrl get apiBaseUrl; Option<HttpUrl> get sentryDsn;/// The PocketBase server that marks sync with. `None` builds an app
/// that keeps marks on the device only.
 Option<HttpUrl> get syncUrl;



@override
bool operator ==(Object other) {
  final _this = this as AppConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&(identical(other.environment, _this.environment) || other.environment == _this.environment)&&(identical(other.apiBaseUrl, _this.apiBaseUrl) || other.apiBaseUrl == _this.apiBaseUrl)&&(identical(other.sentryDsn, _this.sentryDsn) || other.sentryDsn == _this.sentryDsn)&&(identical(other.syncUrl, _this.syncUrl) || other.syncUrl == _this.syncUrl));
}


@override
int get hashCode {
  final _this = this as AppConfig;
  return Object.hash(runtimeType,_this.environment,_this.apiBaseUrl,_this.sentryDsn,_this.syncUrl);
}

@override
String toString() {
  final _this = this as AppConfig;
  return 'AppConfig(environment: ${_this.environment}, apiBaseUrl: ${_this.apiBaseUrl}, sentryDsn: ${_this.sentryDsn}, syncUrl: ${_this.syncUrl})';
}


}





/// @nodoc


class _AppConfig extends AppConfig {
  const _AppConfig({required this.environment, required this.apiBaseUrl, required this.sentryDsn, required this.syncUrl}): super._();
  

@override final  AppEnvironment environment;
@override final  HttpUrl apiBaseUrl;
@override final  Option<HttpUrl> sentryDsn;
/// The PocketBase server that marks sync with. `None` builds an app
/// that keeps marks on the device only.
@override final  Option<HttpUrl> syncUrl;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&(identical(other.environment, environment) || other.environment == environment)&&(identical(other.apiBaseUrl, apiBaseUrl) || other.apiBaseUrl == apiBaseUrl)&&(identical(other.sentryDsn, sentryDsn) || other.sentryDsn == sentryDsn)&&(identical(other.syncUrl, syncUrl) || other.syncUrl == syncUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,environment,apiBaseUrl,sentryDsn,syncUrl);
}

@override
String toString() {
    return 'AppConfig._internal(environment: $environment, apiBaseUrl: $apiBaseUrl, sentryDsn: $sentryDsn, syncUrl: $syncUrl)';
}


}




// dart format on
