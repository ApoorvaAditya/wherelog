import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/design_system/app_icon.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/routes/milestones_route.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// Counts and percentages for every kind of place: how many count as
/// visited, out of how many, with a bar for the share.
class StatsView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.statsTitle),
      actions: [
        AdaptiveIconButton(
          icon: AppIcons.milestones,
          label: context.l10n.milestonesOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const MilestonesRoute().push<void>(context),
        ),
      ],
    ),
    body: SafeArea(
      child: BlocBuilder<StatsBloc, StatsState>(
        builder: (context, state) => switch (state) {
          StatsLoading() => Center(
            child: CircularProgressIndicator.adaptive(
              semanticsLabel: context.l10n.loadingSemanticLabel,
            ),
          ),
          StatsError() => const _Error(),
          StatsLoaded(:final tallies) => _Tallies(tallies: tallies),
        },
      ),
    ),
  );
}

class _Error extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.placesLoadError, textAlign: TextAlign.center),
          SizedBox(height: context.spacing.md),
          AdaptiveButton(
            label: context.l10n.placesRetry,
            onPressed: () =>
                context.read<StatsBloc>().add(const StatsEvent.requested()),
          ),
        ],
      ),
    ),
  );
}

class _Tallies extends StatelessWidget {
  const new({required this.tallies});

  final List<PlaceTally> tallies;

  @override
  Widget build(BuildContext context) => ListView(
    padding: EdgeInsets.all(context.spacing.md),
    children: [
      for (final tally in tallies) _TallyRow(tally: tally),
      Text(
        context.l10n.statsFootnote,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}

class _TallyRow extends StatelessWidget {
  const new({required this.tally});

  final PlaceTally tally;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final inks = context.mapInks;
    final kind = tally.kind.pluralLabel(l10n);
    final total = switch (tally.total) {
      Some(:final value) => l10n.statsOfTotal(value),
      None() => l10n.statsMarked,
    };
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.lg),
      child: MergeSemantics(
        child: Semantics(
          container: true,
          label: l10n.statsRowSemanticLabel(kind, tally.visited, total),
          excludeSemantics: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(kind, style: context.textTheme.titleMedium),
                  ),
                  if (tally.share case Some(:final value))
                    Text(
                      l10n.statsShare(value),
                      style: context.textTheme.labelLarge,
                    ),
                ],
              ),
              Wrap(
                spacing: context.spacing.sm,
                crossAxisAlignment: WrapCrossAlignment.end,
                children: [
                  Text(
                    l10n.statsCount(tally.visited),
                    style: context.textTheme.headlineMedium,
                  ),
                  Text(total, style: context.textTheme.bodyLarge),
                ],
              ),
              if (tally.share case Some(:final value))
                Padding(
                  padding: EdgeInsets.only(top: context.spacing.xs),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(context.spacing.xs),
                    child: LinearProgressIndicator(
                      value: value,
                      minHeight: context.spacing.sm,
                      color: inks.lived,
                      backgroundColor: inks.unmarked,
                    ),
                  ),
                ),
              if (tally.notCounted > 0)
                Padding(
                  padding: EdgeInsets.only(top: context.spacing.xs),
                  child: Text(
                    l10n.statsNotCounted(tally.notCounted),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
