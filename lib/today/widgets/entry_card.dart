import 'package:flutter/material.dart';

import '../../reusable_widgets/app_colors.dart';
import '../../reusable_widgets/app_text_styles.dart';
import '../../reusable_widgets/app_theme.dart';
import '../../reusable_widgets/entry_badge.dart';
import '../../reusable_widgets/icon_tile.dart';
import '../../sample_data.dart';

/// One diary line on Today.
/// Estimated entries get a mustard border and a "Tap to confirm" badge.
class EntryCard extends StatelessWidget {
  const EntryCard({super.key, required this.entry, this.onTap});

  final SampleEntry entry;

  /// null = the card is not tappable.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppColors.hairline;
    BadgeType badgeType = BadgeType.recipeBook;
    if (entry.isEstimated) {
      borderColor = AppColors.mustard;
      badgeType = BadgeType.estimated;
    }

    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.card),
      side: BorderSide(color: borderColor),
    );

    return Material(
      color: AppColors.paper,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              IconTile(
                icon: entry.icon,
                color: entry.iconColor,
                background: entry.iconBackground,
              ),
              const SizedBox(width: 12),
              // Name and time take the remaining width.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.name,
                      style: AppTextStyles.itemTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(entry.time, style: AppTextStyles.caption),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(entry.kcalText, style: AppTextStyles.itemTitle),
                  const SizedBox(height: 4),
                  EntryBadge(type: badgeType),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
