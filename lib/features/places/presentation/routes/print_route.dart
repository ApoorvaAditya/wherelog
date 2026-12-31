import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/print_view.dart';

part 'print_route.g.dart';

/// The share print screen, starting on the world.
@TypedGoRoute<PrintRoute>(path: '/print')
class PrintRoute extends GoRouteData with $PrintRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) =>
        getIt<PrintBloc>()..add(const PrintEvent.shown(MapView.world)),
    child: const PrintView(),
  );
}
