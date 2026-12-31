// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'places_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$placesRoute];

RouteBase get $placesRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $PlacesRoute._fromState,
);

mixin $PlacesRoute on GoRouteData {
  static PlacesRoute _fromState(GoRouterState state) => const PlacesRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
