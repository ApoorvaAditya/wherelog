import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';
import 'package:wherelog/features/account/presentation/pages/account_view.dart';

part 'account_route.g.dart';

/// Signing in to sync marks.
@TypedGoRoute<AccountRoute>(path: '/account')
class AccountRoute extends GoRouteData with $AccountRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => getIt<AccountBloc>()..add(const AccountEvent.started()),
    child: const AccountView(),
  );
}
