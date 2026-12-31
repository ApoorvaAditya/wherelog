import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/stats_view.dart';

part 'stats_route.g.dart';

/// Typed route for the stats screen. Open it with
/// `const StatsRoute().push(context)`.
@TypedGoRoute<StatsRoute>(path: '/stats')
class StatsRoute extends GoRouteData with $StatsRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => getIt<StatsBloc>()..add(const StatsEvent.requested()),
    child: const StatsView(),
  );
}
