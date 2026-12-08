import 'package:flutter/material.dart';

import '../../reusable_widgets/app_colors.dart';
import '../../reusable_widgets/app_text_styles.dart';
import '../../reusable_widgets/app_theme.dart';
import '../../reusable_widgets/entry_badge.dart';
import '../../sample_data.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});

  final SampleRecipe recipe;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.paper,
        border: Border.all(color: AppColors.hairline),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo placeholder until recipes carry real photos (Step 4).
          Container(
            height: 96,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.sageWash,
              borderRadius: BorderRadius.circular(AppRadius.tile),
            ),
            child: Icon(recipe.icon, size: 26, color: AppColors.sage),
          ),
          const SizedBox(height: 8),
          Text(
            recipe.name,
            style: AppTextStyles.itemTitle.copyWith(fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            recipe.kcalText,
            style: AppTextStyles.caption.copyWith(fontSize: 11),
          ),
          const SizedBox(height: 6),
          const EntryBadge(type: BadgeType.calibrated),
        ],
      ),
    );
  }
}
