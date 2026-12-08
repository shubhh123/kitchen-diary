import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';
import 'app_theme.dart';

/// Pinned primary button at the bottom of a screen,
/// with an optional reassurance line underneath.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    super.key,
    required this.label,
    required this.onPressed,
    this.footnote,
  });

  final String label;
  final VoidCallback onPressed;
  final String? footnote;

  @override
  Widget build(BuildContext context) {
    final List<Widget> children = [
      FilledButton(onPressed: onPressed, child: Text(label)),
    ];

    final String? footnoteText = footnote;
    if (footnoteText != null) {
      children.add(const SizedBox(height: 10));
      children.add(
        Text(
          footnoteText,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
      );
    }

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(
          AppTheme.screenPadding,
          16,
          AppTheme.screenPadding,
          24,
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
  }
}
