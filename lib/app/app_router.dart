import 'package:app_core/app_core.dart';
import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNTabBarRouteObserver;
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:wherelog/app/not_found_page.dart';
import 'package:wherelog/features/account/presentation/routes/account_route.dart';
import 'package:wherelog/features/places/presentation/routes/milestones_route.dart';
import 'package:wherelog/features/places/presentation/routes/places_route.dart';
import 'package:wherelog/features/places/presentation/routes/print_route.dart';
import 'package:wherelog/features/places/presentation/routes/stats_route.dart';
import 'package:wherelog/features/settings/presentation/routes/settings_route.dart';

/// Builds the app's router.
///
/// Each feature declares its typed routes (`@TypedGoRoute`) in its own
/// `presentation/routes/` folder; register the generated `$xxxRoute` getter
/// here. Unknown locations (bad deep links, typed web URLs) show
/// [NotFoundPage].
///
/// [policy] decides what a signed-out user may open (the default is
/// everything); it is re-evaluated whenever [refreshListenable] notifies, for
/// example when the sign-in state changes.
GoRouter createAppRouter({
  required SessionStatus session,
  required AuthRoutePolicy policy,
  Listenable? refreshListenable,
  String? initialLocation,
}) => GoRouter(
  initialLocation: initialLocation ?? const PlacesRoute().location,
  refreshListenable: refreshListenable,
  redirect: (_, state) =>
      policy.redirect(session.state, state.uri).toNullable(),
  routes: [
    $placesRoute,
    $statsRoute,
    $milestonesRoute,
    $printRoute,
    $settingsRoute,
    $accountRoute,
  ],
  errorBuilder: (_, _) => const NotFoundPage(),
  // Keeps native Liquid Glass views below sheets and dialogs pushed on top.
  observers: [CNTabBarRouteObserver()],
);
