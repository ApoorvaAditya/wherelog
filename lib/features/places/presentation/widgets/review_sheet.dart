import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/design_system/app_icon.dart';
import 'package:wherelog/design_system/grouped_list.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/widgets/place_sheet.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// The notice Android shows while places are found in the background.
LocationNotice locationNoticeOf(AppLocalizations l10n) =>
    (title: l10n.reviewNoticeTitle, text: l10n.reviewNoticeText);

/// The switch for finding places from the phone's location, and the
/// places found, each to confirm with a level or dismiss.
class ReviewSheet extends StatelessWidget {
  /// Creates the sheet.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return SafeArea(
      child: BlocBuilder<DetectionBloc, DetectionState>(
        builder: (context, state) => SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: spacing.md),
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.reviewTitle,
                    style: context.textTheme.headlineSmall,
                  ),
                ),
              ),
              SizedBox(height: spacing.md),
              ...switch (state) {
                DetectionLoading() => [
                  Center(
                    child: CircularProgressIndicator.adaptive(
                      semanticsLabel: l10n.loadingSemanticLabel,
                    ),
                  ),
                ],
                DetectionError() => [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: spacing.md),
                    child: Text(l10n.placesLoadError),
                  ),
                ],
                DetectionReady(
                  :final on,
                  :final pending,
                  :final access,
                  :final failure,
                ) =>
                  [
                    GroupedSection(
                      footer: access
                          .flatMap((access) => _accessNote(l10n, access))
                          .toNullable(),
                      children: [
                        GroupedRow(
                          title: Text(l10n.reviewSwitch),
                          subtitle: Text(l10n.reviewSwitchHint),
                          trailing: Switch.adaptive(
                            value: on,
                            onChanged: (turnOn) =>
                                context.read<DetectionBloc>().add(
                                  turnOn
                                      ? DetectionEvent.turnedOn(
                                          locationNoticeOf(l10n),
                                        )
                                      : const DetectionEvent.turnedOff(),
                                ),
                          ),
                        ),
                      ],
                    ),
                    if (failure.isSome())
                      Padding(
                        padding: EdgeInsets.all(spacing.md),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            l10n.placesSaveError,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.error,
                            ),
                          ),
                        ),
                      ),
                    GroupedSection(
                      header: l10n.reviewWaiting,
                      children: [
                        if (pending.isEmpty)
                          GroupedRow(title: Text(l10n.reviewNothing)),
                        for (final place in pending.reversed)
                          _Waiting(place: place),
                      ],
                    ),
                  ],
              },
            ],
          ),
        ),
      ),
    );
  }

  static Option<String> _accessNote(
    AppLocalizations l10n,
    LocationAccess access,
  ) => switch (access) {
    LocationAccess.always => const None(),
    LocationAccess.whileOpen => Some(l10n.reviewAccessWhileOpen),
    LocationAccess.denied ||
    LocationAccess.deniedForever => Some(l10n.reviewAccessDenied),
    LocationAccess.unavailable => Some(l10n.reviewAccessUnavailable),
  };
}

class _Waiting extends StatelessWidget {
  const new({required this.place});

  final DetectedPlace place;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final (name, nameLocale) = place.located.name.inLocale(locale);
    final seen = l10n.reviewSeenOn(place.seenAt.toLocal());
    final where = place.located.where.map((where) => where.inLocale(locale).$1);
    final bloc = context.read<DetectionBloc>();
    return GroupedRow(
      title: Text(name, locale: nameLocale),
      subtitle: Text(
        where.match(() => seen, (where) => l10n.reviewWhereSeen(where, seen)),
      ),
      trailing: AdaptiveIconButton(
        icon: AppIcons.dismiss,
        label: l10n.reviewDismiss(name),
        emphasis: ButtonEmphasis.subtle,
        onPressed: () => bloc.add(DetectionEvent.dismissed(place)),
      ),
      onTap: () {
        final _ = showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (sheet) => PlaceSheet(
            name: name,
            nameLocale: nameLocale,
            level: const None(),
            markedByHand: false,
            onMarked: (level) {
              bloc.add(DetectionEvent.confirmed(place, level));
              Navigator.pop(sheet);
            },
            // Not marked, so the sheet offers no clear.
            onCleared: Navigator.of(sheet).pop,
          ),
        );
      },
    );
  }
}
