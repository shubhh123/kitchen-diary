import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// "−  value  +" control.
///
/// Usage:
/// ```dart
/// StepperField(
///   valueText: '2',
///   subject: 'usual count',
///   canDecrease: _rotiCount > 1,
///   canIncrease: _rotiCount < 10,
///   onDecrease: _decreaseRotiCount,
///   onIncrease: _increaseRotiCount,
/// )
/// ```
class StepperField extends StatelessWidget {
  const StepperField({
    super.key,
    required this.valueText,
    required this.subject,
    required this.canDecrease,
    required this.canIncrease,
    required this.onDecrease,
    required this.onIncrease,
  });

  /// What is shown between the buttons, e.g. "1 tsp".
  final String valueText;

  /// Used in the buttons' tooltips, e.g. "Decrease ghee amount".
  final String subject;

  /// When false, that button is greyed out (the value is at its limit).
  final bool canDecrease;
  final bool canIncrease;

  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StepButton(
          icon: Icons.remove,
          tooltip: 'Decrease $subject',
          isEnabled: canDecrease,
          onPressed: onDecrease,
        ),
        SizedBox(
          width: 88,
          child: Text(
            valueText,
            textAlign: TextAlign.center,
            style: AppTextStyles.itemTitle.copyWith(fontSize: 15),
          ),
        ),
        _StepButton(
          icon: Icons.add,
          tooltip: 'Increase $subject',
          isEnabled: canIncrease,
          onPressed: onIncrease,
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.tooltip,
    required this.isEnabled,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final bool isEnabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Flutter disables a button whose onPressed is null.
    VoidCallback? action;
    if (isEnabled) {
      action = onPressed;
    }

    // 32px circle, padded to a 48px tap target.
    return IconButton(
      tooltip: tooltip,
      onPressed: action,
      icon: Icon(icon, size: 16),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        side: const BorderSide(color: AppColors.hairline),
        fixedSize: const Size.square(32),
        minimumSize: const Size.square(32),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
