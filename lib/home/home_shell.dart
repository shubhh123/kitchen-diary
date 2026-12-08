import 'package:flutter/material.dart';

import '../log_meal/log_meal_sheet.dart';
import '../recipe_book/recipe_book_page.dart';
import '../reusable_widgets/app_bottom_nav.dart';
import '../today/today_page.dart';
import '../trends/trends_page.dart';

/// Tabs Today / Recipes / Trends with the bottom nav.
/// IndexedStack keeps every tab alive, so scroll position and filters survive
/// switching tabs. The "+" (log a meal) button shows on Today only.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const int _todayTabIndex = 0;

  static const List<AppBottomNavItem> _tabs = [
    AppBottomNavItem(icon: Icons.wb_sunny_outlined, label: 'Today'),
    AppBottomNavItem(icon: Icons.menu_book_outlined, label: 'Recipes'),
    AppBottomNavItem(icon: Icons.show_chart, label: 'Trends'),
  ];

  int _selectedTabIndex = _todayTabIndex;

  // ---------------- Actions ----------------

  void _onTabSelected(int newIndex) {
    setState(() {
      _selectedTabIndex = newIndex;
    });
  }

  void _openLogMealSheet() {
    showLogMealSheet(context);
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedTabIndex,
        children: const [TodayPage(), RecipeBookPage(), TrendsPage()],
      ),
      floatingActionButton: _buildLogMealButton(),
      bottomNavigationBar: AppBottomNav(
        items: _tabs,
        selectedIndex: _selectedTabIndex,
        onTabSelected: _onTabSelected,
      ),
    );
  }

  /// Returns null on other tabs, which hides the button.
  Widget? _buildLogMealButton() {
    if (_selectedTabIndex != _todayTabIndex) {
      return null;
    }
    return FloatingActionButton(
      tooltip: 'Log a meal',
      onPressed: _openLogMealSheet,
      child: const Icon(Icons.add, size: 26),
    );
  }
}
