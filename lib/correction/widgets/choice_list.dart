import 'package:flutter/material.dart';

import '../../reusable_widgets/app_colors.dart';
import '../../reusable_widgets/app_text_styles.dart';
import '../../reusable_widgets/app_theme.dart';
import '../../reusable_widgets/has_label.dart';

/// Full-width, single-choice answers stacked vertically.
/// Same API as PillSelector:
/// ```dart
/// ChoiceList<OilAmount>(
///   options: OilAmount.values,
///   selectedOption: _selectedOil,
///   onChanged: _onOilChanged,
/// )
/// ```
class ChoiceList<T extends HasLabel> extends StatelessWidget {
  const ChoiceList({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.onChanged,
  });

  final List<T> options;
  final T selectedOption;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final List<Widget> tiles = [];
    for (final T option in options) {
      tiles.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _ChoiceTile(
            label: option.label,
            isSelected: option == selectedOption,
            onTap: () {
              onChanged(option);
            },
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: tiles,
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color borderColor = AppColors.hairline;
    Color backgroundColor = AppColors.paper;
    Color textColor = AppColors.inkSoft;
    FontWeight textWeight = FontWeight.w400;
    if (isSelected) {
      borderColor = AppColors.terracotta;
      backgroundColor = AppColors.terracottaWash;
      textColor = AppColors.terracotta;
      textWeight = FontWeight.w600;
    }

    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.tile),
      side: BorderSide(color: borderColor),
    );

    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: isSelected,
      child: Material(
        color: backgroundColor,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Text(
              label,
              style: AppTextStyles.subtitle.copyWith(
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
