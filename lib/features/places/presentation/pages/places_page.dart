import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/places_view.dart';

/// Route entry for the places screen: creates the [PlacesBloc] and shows
/// [PlacesView], with the [DetectionBloc] that finds places from the
/// phone's location and the [SyncBloc] that syncs the marks.
class PlacesPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => getIt<PlacesBloc>()..add(const PlacesEvent.started()),
      ),
      // PlacesView starts it: the notice needs the app's language.
      BlocProvider(create: (_) => getIt<DetectionBloc>()),
      BlocProvider(
        create: (_) => getIt<SyncBloc>()..add(const SyncEvent.started()),
      ),
    ],
    child: const PlacesView(),
  );
}
