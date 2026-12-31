import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/presentation/pages/places_page.dart';

part 'places_route.g.dart';

/// Typed route for the places screen, the app's home.
@TypedGoRoute<PlacesRoute>(path: '/')
class PlacesRoute extends GoRouteData with $PlacesRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const PlacesPage();
}
