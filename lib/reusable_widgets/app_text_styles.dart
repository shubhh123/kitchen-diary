import 'package:flutter/painting.dart';

import 'app_colors.dart';

/// Type scale taken from the wireframe.
/// Fraunces = display (dates, titles, big numbers, gentle notes).
/// Work Sans = body and UI.
class AppTextStyles {
  AppTextStyles._();

  static const String display = 'Fraunces';
  static const String body = 'WorkSans';

  // ---------------- Fraunces ----------------

  /// Onboarding headline — "Teach us your roti."
  static const TextStyle screenTitle = TextStyle(
    fontFamily: display,
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: AppColors.ink,
  );

  /// Today date headline, Recipe Book title, calorie range on Correction.
  static const TextStyle pageHeadline = TextStyle(
    fontFamily: display,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    height: 1.15,
    color: AppColors.ink,
  );

  /// Bottom sheet title — "What did you eat?"
  static const TextStyle sheetTitle = TextStyle(
    fontFamily: display,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Section heading — "Today's entries", "Help me get this right".
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: display,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Big number inside the progress ring.
  static const TextStyle ringNumber = TextStyle(
    fontFamily: display,
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Non-judgmental narrative line — "nothing to fix, just noting it."
  static const TextStyle gentleNote = TextStyle(
    fontFamily: display,
    fontSize: 13,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.inkSoft,
  );

  // ---------------- Work Sans ----------------

  /// Primary button label.
  static const TextStyle button = TextStyle(
    fontFamily: body,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  /// Card titles and values — entry name, "240 kcal".
  static const TextStyle itemTitle = TextStyle(
    fontFamily: body,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  /// Intro paragraphs.
  static const TextStyle bodyText = TextStyle(
    fontFamily: body,
    fontSize: 14,
    height: 1.5,
    color: AppColors.inkSoft,
  );

  /// Subtitles under headlines, field labels.
  static const TextStyle subtitle = TextStyle(
    fontFamily: body,
    fontSize: 13,
    color: AppColors.inkSoft,
  );

  /// Times, hints, footnotes under CTAs.
  static const TextStyle caption = TextStyle(
    fontFamily: body,
    fontSize: 12,
    color: AppColors.inkSoft,
  );

  /// Bottom nav labels.
  static const TextStyle navLabel = TextStyle(
    fontFamily: body,
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );

  /// "STEP 2 OF 3", "CONFIRM YOUR MEAL" — pass upper-cased text.
  static const TextStyle overline = TextStyle(
    fontFamily: body,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
    color: AppColors.inkSoft,
  );

  /// "Recipe Book", "Tap to confirm", "Calibrated".
  static const TextStyle badge = TextStyle(
    fontFamily: body,
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );
}
