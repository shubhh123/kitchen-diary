import 'package:flutter/material.dart';

import '../reusable_widgets/app_colors.dart';
import '../reusable_widgets/app_text_styles.dart';
import '../reusable_widgets/app_theme.dart';
import '../sample_data.dart';

/// Trends tab: a gentle weekly view — sage within range, mustard a bit above, never red.
/// Static sample data until Step 8 adds TrendsCubit.
class TrendsPage extends StatelessWidget {
  const TrendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppTheme.screenPadding,
          28,
          AppTheme.screenPadding,
          24,
        ),
        children: [
          const Text('Your Week', style: AppTextStyles.pageHeadline),
          const SizedBox(height: 6),
          const Text(sampleWeekRange, style: AppTextStyles.subtitle),
          const SizedBox(height: 28),
          const _WeekChart(days: sampleWeek),
          const SizedBox(height: 12),
          _buildLegend(),
          const SizedBox(height: 20),
          _buildWeekNote(),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Wrap(
        spacing: 16,
        runSpacing: 8,
        children: [
          _LegendItem(
            color: AppColors.sage,
            label: 'Within your typical range',
          ),
          _LegendItem(color: AppColors.mustard, label: 'A bit above'),
        ],
      ),
    );
  }

  Widget _buildWeekNote() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'THIS WEEK',
            style: AppTextStyles.overline.copyWith(letterSpacing: 1),
          ),
          const SizedBox(height: 8),
          Text(
            sampleWeekNote,
            style: AppTextStyles.gentleNote.copyWith(
              fontSize: 15,
              height: 1.6,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}

/// White card with a thin border — shared by the chart and the note.
BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: AppColors.paper,
    border: Border.all(color: AppColors.hairline),
    borderRadius: BorderRadius.circular(AppRadius.card),
  );
}

/// Seven bars, Monday to Sunday.
class _WeekChart extends StatelessWidget {
  const _WeekChart({required this.days});

  final List<SampleWeekDay> days;

  /// One sentence for screen readers, since they can't "see" the bars.
  String _describeWeek() {
    final List<String> parts = [];
    for (final SampleWeekDay day in days) {
      if (day.isAboveTypical) {
        parts.add('${day.fullName} a bit above');
      } else {
        parts.add('${day.fullName} within');
      }
    }
    return 'Daily intake compared with your typical range: ${parts.join(', ')}.';
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> bars = [];
    for (final SampleWeekDay day in days) {
      bars.add(_DayBar(day: day));
    }

    return Semantics(
      label: _describeWeek(),
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 20, 14, 14),
          decoration: _cardDecoration(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: bars,
          ),
        ),
      ),
    );
  }
}

/// A grey rounded track with a coloured fill rising from the bottom.
class _DayBar extends StatelessWidget {
  const _DayBar({required this.day});

  static const double _trackHeight = 80;
  static const double _barWidth = 22;

  final SampleWeekDay day;

  @override
  Widget build(BuildContext context) {
    Color fillColor = AppColors.sage;
    if (day.isAboveTypical) {
      fillColor = AppColors.mustard;
    }
    final double fillHeight = _trackHeight * day.barFraction.clamp(0.0, 1.0);
    final BorderRadius roundedEnds = BorderRadius.circular(_barWidth / 2);

    return Column(
      children: [
        Container(
          width: _barWidth,
          height: _trackHeight,
          alignment: Alignment.bottomCenter,
          decoration: BoxDecoration(
            color: AppColors.hairline,
            borderRadius: roundedEnds,
          ),
          child: Container(
            height: fillHeight,
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: roundedEnds,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day.shortName,
          style: AppTextStyles.navLabel.copyWith(color: AppColors.inkSoft),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppTextStyles.caption.copyWith(fontSize: 11)),
      ],
    );
  }
}
