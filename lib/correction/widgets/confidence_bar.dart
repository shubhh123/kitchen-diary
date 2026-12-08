import 'package:flutter/material.dart';

import '../../reusable_widgets/app_colors.dart';
import '../../reusable_widgets/app_text_styles.dart';

/// Low ↔ High confidence meter. Mustard fill: an estimate, not a verdict.
class ConfidenceBar extends StatelessWidget {
  const ConfidenceBar({super.key, required this.value});

  /// 0.0 = no confidence, 1.0 = fully confident.
  final double value;

  /// Word read out by screen readers.
  String get _levelName {
    if (value < 0.4) {
      return 'low';
    } else if (value < 0.75) {
      return 'medium';
    } else {
      return 'high';
    }
  }

  @override
  Widget build(BuildContext context) {
    final double filledFraction = value.clamp(0.0, 1.0);
    final TextStyle labelStyle = AppTextStyles.caption.copyWith(fontSize: 10);

    return Semantics(
      label: 'Confidence: $_levelName',
      child: ExcludeSemantics(
        child: Column(
          children: [
            // Grey track with the mustard fill on top of it.
            Container(
              height: 8,
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: AppColors.hairline,
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                widthFactor: filledFraction,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.mustard,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text('Low confidence', style: labelStyle)),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'High confidence',
                    style: labelStyle,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
