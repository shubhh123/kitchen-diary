import 'package:flutter/material.dart';

import 'recipe_book/meal_type.dart';
import 'reusable_widgets/app_colors.dart';

// Hard-coded data for the static screens (Step 1), copied from the wireframe.
// Replaced by ObjectBox + cubits from Step 2 onward — delete this file then.

// ---------------- Today ----------------

class SampleDay {
  const SampleDay({
    required this.dateHeadline,
    required this.dayLine,
    required this.userInitial,
    required this.consumedText,
    required this.typicalText,
    required this.progress,
    required this.note,
  });

  final String dateHeadline;
  final String dayLine;
  final String userInitial;
  final String consumedText;
  final String typicalText;

  /// How full the ring is: consumed ÷ typical (1.0 = full ring).
  final double progress;

  /// Gentle, non-judgmental line at the bottom of Today.
  final String note;
}

const SampleDay sampleDay = SampleDay(
  dateHeadline: 'Tuesday, Sept 26',
  dayLine: 'Day 14 · 3 of 3 meals logged',
  userInitial: 'S',
  consumedText: '1,540',
  typicalText: '~1,800 typical',
  progress: 1540 / 1800,
  note: 'A little lighter than yesterday — nothing to fix, just noting it.',
);

class SampleEntry {
  const SampleEntry({
    required this.name,
    required this.time,
    required this.kcalText,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    this.isEstimated = false,
  });

  final String name;
  final String time;
  final String kcalText;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;

  /// true = a guess the user should confirm; false = from the Recipe Book.
  final bool isEstimated;
}

const List<SampleEntry> sampleEntries = [
  SampleEntry(
    name: 'Idli & Sambar',
    time: '8:10 AM',
    kcalText: '240 kcal',
    icon: Icons.breakfast_dining_outlined,
    iconColor: AppColors.sage,
    iconBackground: AppColors.sageWash,
  ),
  SampleEntry(
    name: 'Mixed Veg Curry + Rice',
    time: '1:30 PM',
    kcalText: '380–460 kcal',
    icon: Icons.photo_camera_outlined,
    iconColor: AppColors.mustard,
    iconBackground: AppColors.mustardWash,
    isEstimated: true,
  ),
  SampleEntry(
    name: 'Filter Coffee',
    time: '4:00 PM',
    kcalText: '60 kcal',
    icon: Icons.coffee_outlined,
    iconColor: AppColors.terracotta,
    iconBackground: AppColors.terracottaWash,
  ),
];

// ---------------- Recipe Book / Log a Meal ----------------

class SampleRecipe {
  const SampleRecipe({
    required this.name,
    required this.kcalText,
    required this.mealType,
    required this.icon,
  });

  final String name;
  final String kcalText;
  final MealType mealType;
  final IconData icon;
}

const List<SampleRecipe> sampleRecipes = [
  SampleRecipe(
    name: 'Roti & Dal',
    kcalText: '≈320 kcal · your plate',
    mealType: MealType.dinner,
    icon: Icons.bakery_dining_outlined,
  ),
  SampleRecipe(
    name: 'Idli & Sambar',
    kcalText: '≈240 kcal · 3 idlis',
    mealType: MealType.breakfast,
    icon: Icons.breakfast_dining_outlined,
  ),
  SampleRecipe(
    name: 'Poha',
    kcalText: '≈210 kcal · your bowl',
    mealType: MealType.breakfast,
    icon: Icons.ramen_dining_outlined,
  ),
  SampleRecipe(
    name: 'Filter Coffee',
    kcalText: '≈60 kcal · 1 tumbler',
    mealType: MealType.snack,
    icon: Icons.coffee_outlined,
  ),
  SampleRecipe(
    name: 'Chicken Curry & Rice',
    kcalText: '≈520 kcal · your plate',
    mealType: MealType.lunch,
    icon: Icons.dinner_dining_outlined,
  ),
  SampleRecipe(
    name: 'Curd Rice',
    kcalText: '≈280 kcal · your bowl',
    mealType: MealType.lunch,
    icon: Icons.rice_bowl_outlined,
  ),
];

const List<String> sampleSuggestions = ['Roti + Dal', 'Poha', 'Filter Coffee'];

// ---------------- Trends ----------------

class SampleWeekDay {
  const SampleWeekDay({
    required this.shortName,
    required this.fullName,
    required this.barFraction,
    this.isAboveTypical = false,
  });

  /// Letter under the bar, e.g. "M".
  final String shortName;

  /// Used for screen readers, e.g. "Monday".
  final String fullName;

  /// Bar height as a share of the chart height (0.0 – 1.0).
  final double barFraction;

  /// true = a bit above the typical range (mustard); false = within it (sage).
  final bool isAboveTypical;
}

const String sampleWeekRange = 'Sept 20 – 26';

const List<SampleWeekDay> sampleWeek = [
  SampleWeekDay(shortName: 'M', fullName: 'Monday', barFraction: 0.60),
  SampleWeekDay(shortName: 'T', fullName: 'Tuesday', barFraction: 0.75),
  SampleWeekDay(shortName: 'W', fullName: 'Wednesday', barFraction: 0.50),
  SampleWeekDay(
    shortName: 'T',
    fullName: 'Thursday',
    barFraction: 0.85,
    isAboveTypical: true,
  ),
  SampleWeekDay(shortName: 'F', fullName: 'Friday', barFraction: 0.70),
  SampleWeekDay(shortName: 'S', fullName: 'Saturday', barFraction: 0.40),
  SampleWeekDay(shortName: 'S', fullName: 'Sunday', barFraction: 0.65),
];

const String sampleWeekNote =
    'You’ve been consistent with lunch. Dinners have been a touch lighter '
    'than usual — just a pattern, nothing to fix.';
