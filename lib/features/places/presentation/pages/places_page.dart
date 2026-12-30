import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/places_view.dart';

/// Route entry for the places screen: creates the [PlacesBloc] and shows
/// [PlacesView].
class PlacesPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<PlacesBloc>()..add(const PlacesEvent.started()),
    child: const PlacesView(),
  );
}
