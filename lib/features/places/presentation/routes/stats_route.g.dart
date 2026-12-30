// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$statsRoute];

RouteBase get $statsRoute => GoRouteData.$route(
  path: '/stats',
  hasOverriddenOnExit: false,
  factory: $StatsRoute._fromState,
);

mixin $StatsRoute on GoRouteData {
  static StatsRoute _fromState(GoRouterState state) => const StatsRoute();

  @override
  String get location => GoRouteData.$location('/stats');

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
