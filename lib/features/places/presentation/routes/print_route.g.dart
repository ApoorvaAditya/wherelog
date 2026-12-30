// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$printRoute];

RouteBase get $printRoute => GoRouteData.$route(
  path: '/print',
  hasOverriddenOnExit: false,
  factory: $PrintRoute._fromState,
);

mixin $PrintRoute on GoRouteData {
  static PrintRoute _fromState(GoRouterState state) => const PrintRoute();

  @override
  String get location => GoRouteData.$location('/print');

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
