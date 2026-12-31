import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:app_share/app_share.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/design_system/adaptive_segmented_control.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/widgets/map_print.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// Width of the shared image, in pixels.
const double printPixelWidth = 1080;

/// File name of the shared image.
const String printFileName = 'wherelog-print.png';

/// A preview of the print, a choice of map, and a button to share it.
class PrintView extends HookWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final printKey = useMemoized(GlobalKey.new);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.printTitle)),
      body: SafeArea(
        child: BlocBuilder<PrintBloc, PrintState>(
          builder: (context, state) {
            final view = switch (state) {
              PrintLoading(:final view) ||
              PrintError(:final view) ||
              PrintLoaded(:final view) => view,
            };
            return ListView(
              padding: EdgeInsets.all(spacing.md),
              children: [
                AdaptiveSegmentedControl<_PrintChoice>(
                  values: _PrintChoice.values,
                  selected: _PrintChoice.of(view),
                  labelOf: (choice) => choice.view.label(l10n),
                  semanticLabel: l10n.mapViewSemanticLabel,
                  onChanged: (choice) => context.read<PrintBloc>().add(
                    PrintEvent.shown(choice.view),
                  ),
                ),
                SizedBox(height: spacing.md),
                ...switch (state) {
                  PrintLoading() => [
                    Center(
                      child: CircularProgressIndicator.adaptive(
                        semanticsLabel: l10n.loadingSemanticLabel,
                      ),
                    ),
                  ],
                  PrintError() => [
                    Text(l10n.placesLoadError, textAlign: TextAlign.center),
                    SizedBox(height: spacing.md),
                    Center(
                      child: AdaptiveButton(
                        label: l10n.placesRetry,
                        onPressed: () => context.read<PrintBloc>().add(
                          PrintEvent.shown(view),
                        ),
                      ),
                    ),
                  ],
                  PrintLoaded(:final map, :final log, :final shareFailure) => [
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Semantics(
                          container: true,
                          excludeSemantics: true,
                          image: true,
                          label: l10n.printSemanticLabel(view.label(l10n)),
                          child: RepaintBoundary(
                            key: printKey,
                            child: MapPrint(map: map, log: log),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: spacing.md),
                    Center(
                      child: Builder(
                        builder: (button) => AdaptiveButton(
                          label: l10n.printShare,
                          onPressed: () async {
                            final bloc = context.read<PrintBloc>();
                            final anchor = ShareAnchor.of(button);
                            final text = l10n.printShareText;
                            final png = await capturePng(printKey);
                            bloc.add(
                              PrintEvent.shared(
                                png.flatMap(
                                  (bytes) => ShareImage.create(
                                    bytes,
                                    fileName: printFileName,
                                    text: Some(text),
                                  ).toOption(),
                                ),
                                anchor,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    ...shareFailure.match(
                      () => const <Widget>[],
                      (_) => [
                        SizedBox(height: spacing.sm),
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            l10n.printShareError,
                            textAlign: TextAlign.center,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.theme.colorScheme.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                },
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The widget under [key], drawn as a PNG [printPixelWidth] pixels wide.
/// `None` when it is not on screen or cannot be encoded.
Future<Option<Uint8List>> capturePng(GlobalKey key) async {
  final boundary = key.currentContext?.findRenderObject();
  if (boundary is! RenderRepaintBoundary || !boundary.hasSize) {
    return const None();
  }
  final image = await boundary.toImage(
    pixelRatio: printPixelWidth / boundary.size.width,
  );
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return Option.fromNullable(data).map((data) => data.buffer.asUint8List());
}

enum _PrintChoice {
  world,
  usStates,
  usCounties;

  /// The map this segment prints.
  MapView get view => switch (this) {
    world => MapView.world,
    usStates => MapView.usStates,
    usCounties => MapView.usCounties,
  };

  /// The segment of [view]; anything else prints the world.
  static _PrintChoice of(MapView view) => switch (view) {
    UsStatesView() => usStates,
    UsCountiesView() => usCounties,
    WorldView() || RegionsView() || CitiesView() => world,
  };
}
