import 'package:flutter/material.dart';

import '../reusable_widgets/app_colors.dart';
import '../reusable_widgets/app_text_styles.dart';
import '../reusable_widgets/app_theme.dart';
import '../reusable_widgets/progress_ring.dart';
import '../routing/app_routes.dart';
import '../sample_data.dart';
import 'widgets/entry_card.dart';
import 'widgets/kitchen_tree.dart';

/// Home tab: date headline, organic ring, diary of today's entries.
/// Static sample data until Step 5 adds TodayCubit.
class TodayPage extends StatelessWidget {
  const TodayPage({super.key});

  // ---------------- Actions ----------------

  void _openCorrection(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.correction);
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          // Decorative tree peeking in at the top-right, behind everything.
          const Positioned(top: -36, right: -46, child: KitchenTree()),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  AppTheme.screenPadding,
                  28,
                  AppTheme.screenPadding,
                  12,
                ),
                child: _Header(day: sampleDay),
              ),
              Expanded(child: _buildDiary(context)),
            ],
          ),
        ],
      ),
    );
  }

  /// Scrollable part: ring, entry cards, gentle note.
  Widget _buildDiary(BuildContext context) {
    final List<Widget> children = [
      _buildRing(),
      const Text('Today’s entries', style: AppTextStyles.sectionTitle),
      const SizedBox(height: 12),
    ];

    for (final SampleEntry entry in sampleEntries) {
      children.add(_buildEntryCard(context, entry));
    }

    children.add(
      Padding(
        padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
        child: Text(sampleDay.note, style: AppTextStyles.gentleNote),
      ),
    );

    return ListView(
      // Big bottom padding keeps the last card clear of the + button.
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        8,
        AppTheme.screenPadding,
        96,
      ),
      children: children,
    );
  }

  Widget _buildRing() {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      child: Center(
        // Screen readers hear one sentence instead of two loose numbers.
        child: Semantics(
          label:
              '${sampleDay.consumedText} kilocalories today, '
              '${sampleDay.typicalText}',
          child: ExcludeSemantics(
            child: ProgressRing(
              progress: sampleDay.progress,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(sampleDay.consumedText, style: AppTextStyles.ringNumber),
                  Text(
                    'kcal · ${sampleDay.typicalText}',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEntryCard(BuildContext context, SampleEntry entry) {
    // Only estimated entries open Correction; confirmed ones aren't tappable.
    VoidCallback? onTap;
    if (entry.isEstimated) {
      onTap = () {
        _openCorrection(context);
      };
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: EntryCard(entry: entry, onTap: onTap),
    );
  }
}

/// Date headline + "Day 14 · …" line, with the user's initial on the right.
class _Header extends StatelessWidget {
  const _Header({required this.day});

  final SampleDay day;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(day.dateHeadline, style: AppTextStyles.pageHeadline),
              const SizedBox(height: 6),
              Text(day.dayLine, style: AppTextStyles.subtitle),
            ],
          ),
        ),
        CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.terracottaWash,
          child: Text(
            day.userInitial,
            style: AppTextStyles.sectionTitle.copyWith(
              fontSize: 15,
              color: AppColors.terracotta,
            ),
          ),
        ),
      ],
    );
  }
}
