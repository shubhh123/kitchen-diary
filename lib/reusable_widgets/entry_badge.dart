import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

enum BadgeType {
  /// Sage pill with a check — logged from the Recipe Book (Today).
  recipeBook,

  /// Mustard pill — an estimate the user should confirm (Today).
  estimated,

  /// Plain sage text with a check — a calibrated dish (Recipe Book cards).
  calibrated,
}

/// Small status label. Usage: `EntryBadge(type: BadgeType.recipeBook)`
class EntryBadge extends StatelessWidget {
  const EntryBadge({super.key, required this.type});

  final BadgeType type;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case BadgeType.recipeBook:
        return _buildPill(
          label: 'Recipe Book',
          color: AppColors.sage,
          background: AppColors.sageWash,
          showCheck: true,
        );
      case BadgeType.estimated:
        return _buildPill(
          label: 'Tap to confirm',
          color: AppColors.mustard,
          background: AppColors.mustardWash,
          showCheck: false,
        );
      case BadgeType.calibrated:
        return _buildLabel(
          label: 'Calibrated',
          color: AppColors.sage,
          showCheck: true,
        );
    }
  }

  /// The label on a tinted, rounded background.
  Widget _buildPill({
    required String label,
    required Color color,
    required Color background,
    required bool showCheck,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: _buildLabel(label: label, color: color, showCheck: showCheck),
    );
  }

  /// Optional check icon followed by the text.
  Widget _buildLabel({
    required String label,
    required Color color,
    required bool showCheck,
  }) {
    final List<Widget> children = [];
    if (showCheck) {
      children.add(Icon(Icons.check, size: 11, color: color));
      children.add(const SizedBox(width: 4));
    }
    children.add(
      Text(label, style: AppTextStyles.badge.copyWith(color: color)),
    );

    return Row(mainAxisSize: MainAxisSize.min, children: children);
  }
}
