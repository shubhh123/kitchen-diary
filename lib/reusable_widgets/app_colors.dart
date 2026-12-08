import 'package:flutter/painting.dart';

/// "Warm Editorial Journal" palette — see docs/PRODUCT_SPEC.md.
/// Widgets use these tokens only; never hard-code hex values elsewhere.
/// Deliberately no red/green: progress and status never read as pass/fail.
class AppColors {
  AppColors._();

  // Surfaces
  static const Color cream = Color(0xFFFAF6EF); // screen background
  static const Color paper = Color(0xFFFFFDF9); // cards, sheets, bottom nav

  // Text
  static const Color ink = Color(0xFF2B2419);
  static const Color inkSoft = Color(0xFF5C5346);

  // Primary accent — CTAs, active nav, progress ring
  static const Color terracotta = Color(0xFFA8522E);
  static const Color terracottaSoft = Color(0xFFE7B9A0);
  static const Color terracottaWash = Color(0xFFF3E4DA);

  // "Recipe Book / Calibrated", "within typical range"
  static const Color sage = Color(0xFF4F5B3E);
  static const Color sageWash = Color(0xFFE4E8DC);

  // "Estimated / Tap to confirm", "a bit above"
  static const Color mustard = Color(0xFF9C6A1E);
  static const Color mustardWash = Color(0xFFF3E3C4);

  // Borders, dividers, ring track
  static const Color hairline = Color(0xFFE8DFCF);

  // Decorative tree on Today only
  static const Color treeGreen = Color(0xFF3B5A33);
  static const Color treeGreenDeep = Color(0xFF27401F);

  // Dimmed backdrop behind bottom sheets (ink at 38%)
  static const Color scrim = Color(0x612B2419);

  // Label chip over food photos (ink at 55%)
  static const Color photoLabel = Color(0x8C2B2419);
}
