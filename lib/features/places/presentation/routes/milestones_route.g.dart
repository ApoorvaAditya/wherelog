// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milestones_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$milestonesRoute];

RouteBase get $milestonesRoute => GoRouteData.$route(
  path: '/milestones',
  hasOverriddenOnExit: false,
  factory: $MilestonesRoute._fromState,
);

mixin $MilestonesRoute on GoRouteData {
  static MilestonesRoute _fromState(GoRouterState state) =>
      const MilestonesRoute();

  @override
  String get location => GoRouteData.$location('/milestones');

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
