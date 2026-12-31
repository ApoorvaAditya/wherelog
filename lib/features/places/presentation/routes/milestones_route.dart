import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/milestones_view.dart';

part 'milestones_route.g.dart';

/// Typed route for the milestones screen. Open it with
/// `const MilestonesRoute().push(context)`.
@TypedGoRoute<MilestonesRoute>(path: '/milestones')
class MilestonesRoute extends GoRouteData with $MilestonesRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        getIt<MilestonesBloc>()..add(const MilestonesEvent.requested()),
    child: const MilestonesView(),
  );
}
