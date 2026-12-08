import 'package:flutter/material.dart';

import '../reusable_widgets/app_chip.dart';
import '../reusable_widgets/app_search_field.dart';
import '../reusable_widgets/app_text_styles.dart';
import '../reusable_widgets/app_theme.dart';
import '../sample_data.dart';
import 'meal_type.dart';
import 'widgets/recipe_card.dart';

/// Recipes tab: search + meal-type filter over the user's calibrated dishes.
/// Filters sample data locally until Step 3 moves this into RecipeBookCubit.
class RecipeBookPage extends StatefulWidget {
  const RecipeBookPage({super.key});

  @override
  State<RecipeBookPage> createState() => _RecipeBookPageState();
}

class _RecipeBookPageState extends State<RecipeBookPage> {
  /// null means the "All" chip is selected.
  MealType? _selectedMealType;
  String _searchText = '';

  // ---------------- Actions ----------------

  void _onSearchChanged(String newText) {
    setState(() {
      _searchText = newText;
    });
  }

  void _onFilterTapped(MealType? mealType) {
    setState(() {
      _selectedMealType = mealType;
    });
  }

  // ---------------- Filtering ----------------

  /// Recipes that match both the selected chip and the search text.
  List<SampleRecipe> _findMatchingRecipes() {
    final String search = _searchText.trim().toLowerCase();
    final List<SampleRecipe> matches = [];

    for (final SampleRecipe recipe in sampleRecipes) {
      final bool matchesFilter =
          _selectedMealType == null || recipe.mealType == _selectedMealType;
      final bool matchesSearch = recipe.name.toLowerCase().contains(search);
      if (matchesFilter && matchesSearch) {
        matches.add(recipe);
      }
    }
    return matches;
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    final List<SampleRecipe> recipes = _findMatchingRecipes();

    Widget results;
    if (recipes.isEmpty) {
      results = const Center(
        child: Text('No dishes match yet.', style: AppTextStyles.subtitle),
      );
    } else {
      results = _RecipeGrid(recipes: recipes);
    }

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(),
          _buildFilterChips(),
          Expanded(child: results),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        28,
        AppTheme.screenPadding,
        12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Your Recipe Book', style: AppTextStyles.pageHeadline),
          const SizedBox(height: 6),
          Text(
            '${sampleRecipes.length} dishes, tuned to your kitchen',
            style: AppTextStyles.subtitle,
          ),
          const SizedBox(height: 14),
          AppSearchField(
            hintText: 'Search dishes…',
            onChanged: _onSearchChanged,
          ),
        ],
      ),
    );
  }

  /// "All" chip, then one chip per meal type. Scrolls sideways if it's too wide.
  Widget _buildFilterChips() {
    final List<Widget> chips = [_buildFilterChip('All', null)];
    for (final MealType mealType in MealType.values) {
      chips.add(_buildFilterChip(mealType.label, mealType));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.screenPadding),
      child: Row(children: chips),
    );
  }

  Widget _buildFilterChip(String label, MealType? mealType) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: AppChip(
        label: label,
        isSelected: _selectedMealType == mealType,
        onTap: () {
          _onFilterTapped(mealType);
        },
      ),
    );
  }
}

/// Two cards per row. Each row is as tall as its taller card, so long names
/// and large text sizes never overflow.
class _RecipeGrid extends StatelessWidget {
  const _RecipeGrid({required this.recipes});

  final List<SampleRecipe> recipes;

  int get _rowCount => (recipes.length / 2).ceil();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        20,
        AppTheme.screenPadding,
        24,
      ),
      itemCount: _rowCount,
      itemBuilder: _buildRow,
      separatorBuilder: _buildGapBetweenRows,
    );
  }

  Widget _buildRow(BuildContext context, int rowIndex) {
    final int leftIndex = rowIndex * 2;
    final int rightIndex = leftIndex + 1;

    // With an odd number of recipes, the last row has an empty right side.
    Widget rightCell = const SizedBox();
    if (rightIndex < recipes.length) {
      rightCell = RecipeCard(recipe: recipes[rightIndex]);
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: RecipeCard(recipe: recipes[leftIndex])),
          const SizedBox(width: 12),
          Expanded(child: rightCell),
        ],
      ),
    );
  }

  Widget _buildGapBetweenRows(BuildContext context, int index) {
    return const SizedBox(height: 12);
  }
}
