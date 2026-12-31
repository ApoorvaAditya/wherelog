import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// The milestones as stickers: earned ones in pink, slightly turned, the
/// rest flat with how far along they are.
class MilestonesView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.milestonesTitle)),
    body: SafeArea(
      child: BlocBuilder<MilestonesBloc, MilestonesState>(
        builder: (context, state) => switch (state) {
          MilestonesLoading() => Center(
            child: CircularProgressIndicator.adaptive(
              semanticsLabel: context.l10n.loadingSemanticLabel,
            ),
          ),
          MilestonesError() => const _Error(),
          MilestonesLoaded(:final milestones) => _Stickers(
            milestones: milestones,
          ),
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
            onPressed: () => context.read<MilestonesBloc>().add(
              const MilestonesEvent.requested(),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Stickers extends StatelessWidget {
  const new({required this.milestones});

  final List<Milestone> milestones;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final earned = milestones.where((milestone) => milestone.earned).length;
    final open = milestones.where((milestone) => !milestone.earned).toList()
      ..sort((a, b) => b.progress.compareTo(a.progress));
    final next = switch (open) {
      [final first, ...] => l10n.milestonesNextUp(
        first.goal.label(l10n),
        first.have,
        first.need,
      ),
      [] => l10n.milestonesAllEarned,
    };
    return ListView(
      padding: EdgeInsets.all(spacing.md),
      children: [
        Text(
          l10n.milestonesEarnedCount(earned),
          style: context.textTheme.titleMedium,
        ),
        SizedBox(height: spacing.xs),
        Text(next, style: context.textTheme.bodyMedium),
        SizedBox(height: spacing.lg),
        Wrap(
          spacing: spacing.md,
          runSpacing: spacing.md,
          children: [
            for (final (index, milestone) in milestones.indexed)
              _Sticker(milestone: milestone, index: index),
          ],
        ),
      ],
    );
  }
}

class _Sticker extends StatelessWidget {
  const new({required this.milestone, required this.index});

  final Milestone milestone;
  final int index;

  /// How far earned stickers turn, in degrees, so they look stuck on.
  static const List<double> _turns = [-6, 4, -3, 5, -4, 6];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final inks = context.mapInks;
    final colors = context.colorScheme;
    final label = milestone.goal.label(l10n);
    final status = milestone.earned
        ? l10n.milestoneEarned
        : l10n.milestoneProgress(milestone.have, milestone.need);
    final (background, foreground) = milestone.earned
        ? (inks.lived, inks.night)
        : (colors.surfaceContainerHighest, colors.onSurfaceVariant);
    final turn = milestone.earned ? _turns[index % _turns.length] : 0.0;
    return Semantics(
      container: true,
      label: l10n.milestoneSemanticLabel(label, status),
      excludeSemantics: true,
      child: Transform.rotate(
        angle: turn * math.pi / 180,
        child: Container(
          width: 150,
          padding: EdgeInsets.all(spacing.md),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(spacing.md),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: context.textTheme.titleSmall?.copyWith(
                  color: foreground,
                ),
              ),
              SizedBox(height: spacing.xs),
              Text(
                status,
                style: context.textTheme.bodySmall?.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
