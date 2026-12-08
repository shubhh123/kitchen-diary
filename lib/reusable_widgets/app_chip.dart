import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Small rounded chip — Recipe Book filters and Log a Meal suggestions.
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppColors.hairline;
    Color backgroundColor = AppColors.paper;
    Color textColor = AppColors.inkSoft;
    FontWeight textWeight = FontWeight.w400;
    if (isSelected) {
      borderColor = AppColors.terracotta;
      backgroundColor = AppColors.terracotta;
      textColor = AppColors.paper;
      textWeight = FontWeight.w600;
    }

    final StadiumBorder shape = StadiumBorder(
      side: BorderSide(color: borderColor),
    );

    return Semantics(
      selected: isSelected,
      child: Material(
        color: backgroundColor,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            child: Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: textColor,
                fontWeight: textWeight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
