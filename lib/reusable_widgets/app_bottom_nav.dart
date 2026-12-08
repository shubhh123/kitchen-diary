import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

class AppBottomNavItem {
  const AppBottomNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// Flat paper nav bar from the wireframe (no Material indicator pill).
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final List<AppBottomNavItem> items;
  final int selectedIndex;

  /// Called with the index of the tab the user tapped.
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final List<Widget> buttons = [];
    for (int index = 0; index < items.length; index++) {
      buttons.add(
        Expanded(
          child: _NavButton(
            item: items[index],
            isSelected: index == selectedIndex,
            onTap: () {
              onTabSelected(index);
            },
          ),
        ),
      );
    }

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.paper,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(12, 6, 12, 12),
        child: Row(children: buttons),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final AppBottomNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color color = AppColors.inkSoft;
    if (isSelected) {
      color = AppColors.terracotta;
    }

    return Semantics(
      selected: isSelected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(item.icon, size: 20, color: color),
              const SizedBox(height: 4),
              Text(
                item.label,
                style: AppTextStyles.navLabel.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
