import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Shape tokens shared by the theme and custom widgets.
class AppRadius {
  AppRadius._();

  static const double tile = 12; // icon tiles, recipe photos
  static const double card = 16; // entry & recipe cards
  static const double pill = 20; // selector pills
  static const double sheet = 28; // bottom sheet top corners
}

class AppTheme {
  AppTheme._();

  static const double screenPadding = 24;
  static const double buttonHeight = 50;

  static ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: AppColors.terracotta,
      onPrimary: AppColors.paper,
      primaryContainer: AppColors.terracottaWash,
      onPrimaryContainer: AppColors.terracotta,
      secondary: AppColors.sage,
      onSecondary: AppColors.paper,
      secondaryContainer: AppColors.sageWash,
      onSecondaryContainer: AppColors.sage,
      tertiary: AppColors.mustard,
      onTertiary: AppColors.paper,
      tertiaryContainer: AppColors.mustardWash,
      onTertiaryContainer: AppColors.mustard,
      // No red anywhere in the product; real errors use the primary accent.
      error: AppColors.terracotta,
      onError: AppColors.paper,
      surface: AppColors.paper,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.inkSoft,
      outline: AppColors.hairline,
      outlineVariant: AppColors.hairline,
      scrim: AppColors.scrim,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.cream,
      fontFamily: AppTextStyles.body,
      textTheme: const TextTheme(
        headlineLarge: AppTextStyles.screenTitle,
        headlineMedium: AppTextStyles.pageHeadline,
        titleLarge: AppTextStyles.sheetTitle,
        titleMedium: AppTextStyles.sectionTitle,
        titleSmall: AppTextStyles.itemTitle,
        bodyLarge: AppTextStyles.bodyText,
        bodyMedium: AppTextStyles.subtitle,
        bodySmall: AppTextStyles.caption,
        labelLarge: AppTextStyles.button,
        labelSmall: AppTextStyles.navLabel,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.terracotta,
          foregroundColor: AppColors.paper,
          minimumSize: const Size.fromHeight(buttonHeight),
          shape: const StadiumBorder(),
          textStyle: AppTextStyles.button,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.terracotta,
        foregroundColor: AppColors.paper,
        shape: CircleBorder(),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.paper,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.hairline),
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.card)),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.hairline,
        thickness: 1,
        space: 1,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.cream,
        modalBarrierColor: AppColors.scrim,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: AppColors.hairline,
        dragHandleSize: Size(40, 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.sheet),
          ),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.paper,
        hintStyle: AppTextStyles.bodyText,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          borderSide: BorderSide(color: AppColors.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          borderSide: BorderSide(color: AppColors.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(22)),
          borderSide: BorderSide(color: AppColors.terracotta),
        ),
      ),
    );
  }
}
