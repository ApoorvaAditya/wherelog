import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/design_system/adaptive_segmented_control.dart';
import 'package:wherelog/design_system/app_icon.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/l10n/places_failure_message.dart';
import 'package:wherelog/features/places/presentation/routes/print_route.dart';
import 'package:wherelog/features/places/presentation/routes/stats_route.dart';
import 'package:wherelog/features/places/presentation/widgets/flat_place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/globe_place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/map_ink.dart';
import 'package:wherelog/features/places/presentation/widgets/place_list.dart';
import 'package:wherelog/features/places/presentation/widgets/place_sheet.dart';
import 'package:wherelog/features/places/presentation/widgets/review_sheet.dart';
import 'package:wherelog/features/settings/presentation/routes/settings_route.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// The places screen: one map (or its list) and the sheet to mark a place.
/// Expects a [PlacesBloc] above it.
class PlacesView extends HookWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final showList = useState(false);
    final notice = locationNoticeOf(l10n);
    final detection = context.read<DetectionBloc>();
    useEffect(() {
      detection.add(DetectionEvent.started(notice));
      return null;
    }, [detection]);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          if (!_showsCities(context))
            AdaptiveIconButton(
              icon: showList.value ? AppIcons.map : AppIcons.list,
              label: showList.value ? l10n.placesShowMap : l10n.placesShowList,
              emphasis: ButtonEmphasis.subtle,
              onPressed: () => showList.value = !showList.value,
            ),
          AdaptiveIconButton(
            icon: AppIcons.location,
            label: l10n.reviewOpenTooltip,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () => openReview(context),
          ),
          AdaptiveIconButton(
            icon: AppIcons.stats,
            label: l10n.statsOpenTooltip,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () => const StatsRoute().push<void>(context),
          ),
          AdaptiveIconButton(
            icon: AppIcons.share,
            label: l10n.printOpenTooltip,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () => const PrintRoute().push<void>(context),
          ),
          AdaptiveIconButton(
            icon: AppIcons.settings,
            label: l10n.settingsOpenTooltip,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () => const SettingsRoute().push<void>(context),
          ),
        ],
      ),
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<DetectionBloc, DetectionState>(
              listenWhen: (before, after) =>
                  _logOf(after).isSome() && _logOf(before) != _logOf(after),
              listener: (context, state) {
                if (state case DetectionReady(log: Some(value: final log))) {
                  context.read<PlacesBloc>().add(PlacesEvent.logChanged(log));
                }
              },
            ),
            // Marks that came in from another device.
            BlocListener<SyncBloc, SyncState>(
              listenWhen: (before, after) =>
                  after.log.isSome() && before.log != after.log,
              listener: (context, state) {
                if (state.log case Some(value: final log)) {
                  context.read<PlacesBloc>().add(PlacesEvent.logChanged(log));
                }
              },
            ),
            // Marks changed here.
            BlocListener<PlacesBloc, PlacesState>(
              listenWhen: (before, after) => switch ((before, after)) {
                (PlacesLoaded(log: final was), PlacesLoaded(:final log)) =>
                  was != log,
                _ => false,
              },
              listener: (context, _) =>
                  context.read<SyncBloc>().add(const SyncEvent.requested()),
            ),
          ],
          child: BlocConsumer<PlacesBloc, PlacesState>(
            listenWhen: (before, after) => switch ((before, after)) {
              (_, PlacesLoaded(saveFailure: Some())) => before != after,
              _ => false,
            },
            listener: (context, _) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(l10n.placesSaveError))),
            builder: (context, state) => switch (state) {
              PlacesInitial() || PlacesLoading() => const _Loading(),
              PlacesError(:final failure) => _Error(
                message: failure.message(l10n),
              ),
              PlacesLoaded(
                :final view,
                :final map,
                :final log,
                :final regionCountries,
              ) =>
                _Loaded(
                  view: view,
                  map: map,
                  log: log,
                  regionCountries: regionCountries,
                  showList: showList.value,
                ),
            },
          ),
        ),
      ),
    );
  }
}

Option<PlaceLog> _logOf(DetectionState state) => switch (state) {
  DetectionReady(:final log) => log,
  DetectionLoading() || DetectionError() => const None(),
};

/// Opens the places found from the phone's location.
void openReview(BuildContext context) {
  final bloc = context.read<DetectionBloc>();
  final _ = showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => BlocProvider.value(value: bloc, child: const ReviewSheet()),
  );
}

class _ReviewBanner extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return BlocBuilder<DetectionBloc, DetectionState>(
      builder: (context, state) => switch (state) {
        DetectionReady(:final pending) when pending.isNotEmpty => Padding(
          padding: EdgeInsets.fromLTRB(spacing.md, 0, spacing.md, spacing.sm),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: spacing.sm,
            children: [
              Text(
                context.l10n.reviewBanner(pending.length),
                style: context.textTheme.bodyMedium,
              ),
              AdaptiveButton(
                label: context.l10n.reviewBannerAction,
                emphasis: ButtonEmphasis.standard,
                onPressed: () => openReview(context),
              ),
            ],
          ),
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }
}

class _Loading extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Center(
    child: CircularProgressIndicator.adaptive(
      semanticsLabel: context.l10n.loadingSemanticLabel,
    ),
  );
}

class _Error extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          SizedBox(height: context.spacing.md),
          AdaptiveButton(
            label: context.l10n.placesRetry,
            onPressed: () =>
                context.read<PlacesBloc>().add(const PlacesEvent.retried()),
          ),
        ],
      ),
    ),
  );
}

class _Loaded extends StatelessWidget {
  const new({
    required this.view,
    required this.map,
    required this.log,
    required this.regionCountries,
    required this.showList,
  });

  final MapView view;
  final PlaceMap map;
  final PlaceLog log;
  final Set<CountryCode> regionCountries;
  final bool showList;

  void _open(BuildContext context, MapShape shape) {
    final bloc = context.read<PlacesBloc>();
    final (name, nameLocale) = displayNameOf(
      shape,
      Localizations.localeOf(context),
    );
    final _ = showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheet) => PlaceSheet(
        name: name,
        nameLocale: nameLocale,
        level: log.levelOf(shape.place),
        markedByHand: log.isMarkedByHand(shape.place),
        onMarked: (level) {
          bloc.add(PlacesEvent.marked(shape.place, level));
          Navigator.pop(sheet);
        },
        onCleared: () {
          bloc.add(PlacesEvent.cleared(shape.place));
          Navigator.pop(sheet);
        },
        onShowRegions: switch (shape.place) {
          CountryPlace(:final code) when regionCountries.contains(code) => Some(
            () {
              bloc.add(
                PlacesEvent.viewChanged(MapView.regions(code, shape.name)),
              );
              Navigator.pop(sheet);
            },
          ),
          _ => const None(),
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final inks = context.mapInks;
    final fills = inksOf(map, log, inks);
    final visited = map.shapes
        .where(
          (shape) => log
              .levelOf(shape.place)
              .match(() => false, (level) => level.countsAsVisited),
        )
        .length;
    void open(MapShape shape) => _open(context, shape);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(spacing.md, spacing.sm, spacing.md, 0),
          child: switch (view) {
            RegionsView() => Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: spacing.sm,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    view.label(l10n),
                    style: context.textTheme.titleLarge,
                  ),
                ),
                AdaptiveButton(
                  label: l10n.mapViewBackToWorld,
                  emphasis: ButtonEmphasis.subtle,
                  onPressed: () => context.read<PlacesBloc>().add(
                    const PlacesEvent.viewChanged(MapView.world),
                  ),
                ),
              ],
            ),
            WorldView() ||
            UsStatesView() ||
            UsCountiesView() ||
            CitiesView() => AdaptiveSegmentedControl<_MapChoice>(
              values: _MapChoice.values,
              selected: _MapChoice.of(view),
              labelOf: (choice) => choice.view.label(l10n),
              semanticLabel: l10n.mapViewSemanticLabel,
              onChanged: (choice) => context.read<PlacesBloc>().add(
                PlacesEvent.viewChanged(choice.view),
              ),
            ),
          },
        ),
        Padding(
          padding: EdgeInsets.all(spacing.md),
          child: Semantics(
            liveRegion: true,
            child: Text(
              view == MapView.cities
                  ? l10n.placesCitiesVisitedSummary(visited)
                  : l10n.placesVisitedSummary(visited, map.shapes.length),
              style: context.textTheme.titleMedium,
            ),
          ),
        ),
        const _ReviewBanner(),
        Expanded(
          child: showList || view == MapView.cities
              ? PlaceList(map: map, log: log, onSelected: open)
              : Semantics(
                  label: l10n.placesMapSemanticLabel(view.label(l10n)),
                  child: switch (view) {
                    WorldView() => GlobePlaceMap(
                      map: map,
                      fills: fills,
                      paper: inks.paper,
                      sea: inks.border,
                      land: inks.unmarked,
                      border: inks.border,
                      borderWidth: inks.borderWidth,
                      onSelected: open,
                    ),
                    UsStatesView() ||
                    UsCountiesView() ||
                    RegionsView() ||
                    CitiesView() => FlatPlaceMap(
                      map: map,
                      fills: fills,
                      paper: inks.paper,
                      border: inks.border,
                      borderWidth: inks.borderWidth,
                      onSelected: open,
                    ),
                  },
                ),
        ),
      ],
    );
  }
}

/// The maps the segmented control offers, one segment each.
enum _MapChoice {
  world,
  usStates,
  usCounties,
  cities;

  /// The map this segment shows.
  MapView get view => switch (this) {
    world => MapView.world,
    usStates => MapView.usStates,
    usCounties => MapView.usCounties,
    cities => MapView.cities,
  };

  /// The segment of [view]; a country's regions keep the world's.
  static _MapChoice of(MapView view) => switch (view) {
    UsStatesView() => usStates,
    UsCountiesView() => usCounties,
    CitiesView() => cities,
    WorldView() || RegionsView() => world,
  };
}

/// Whether the places screen shows the city list, which has no map to
/// switch to.
bool _showsCities(BuildContext context) =>
    switch (context.watch<PlacesBloc>().state) {
      PlacesLoading(:final view) ||
      PlacesLoaded(:final view) ||
      PlacesError(:final view) => view == MapView.cities,
      PlacesInitial() => false,
    };
