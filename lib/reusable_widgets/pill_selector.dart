import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';
import 'has_label.dart';

/// Single-choice row of pills (flour type, roti size).
///
/// Usage:
/// ```dart
/// PillSelector<FlourType>(
///   options: FlourType.values,
///   selectedOption: _selectedFlour,
///   onChanged: _onFlourChanged,
/// )
/// ```
///
/// `<FlourType>` just says which kind of option this selector holds.
class PillSelector<T extends HasLabel> extends StatelessWidget {
  const PillSelector({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.onChanged,
  });

  final List<T> options;
  final T selectedOption;

  /// Called with the option the user tapped.
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pills = [];
    for (final T option in options) {
      pills.add(
        _Pill(
          label: option.label,
          isSelected: option == selectedOption,
          onTap: () {
            onChanged(option);
          },
        ),
      );
    }

    return Wrap(spacing: 8, runSpacing: 8, children: pills);
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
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

    final StadiumBorder shape = StadiumBorder(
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
