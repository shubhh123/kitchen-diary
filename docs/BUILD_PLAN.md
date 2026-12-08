# Kitchen Diary — Step-by-step Build Plan

Rule: one step at a time, app runs at the end of every step. Tick the box and add a one-line note when done.

## Phase 1 — Offline, no backend, no AI

- [x] **0. Setup** — deps for this step only (flutter_bloc, equatable, get_it), bundle Fraunces + Work Sans,
      `app_colors.dart` / `app_text_styles.dart` / `app_theme.dart`, `app.dart` + routes.
      (Feature folders are created with their first file, not as empty dirs. `app_configuration.dart`
      is deferred until something needs it.)
- [x] **1. Shell + static screens** — bottom nav (Today / Recipes / Trends) + FAB, and all 6 screens built as
      static widgets matching the wireframe with hard-coded data. No cubits yet. (Validates the look early.)
- [ ] **2. Persistence** — ObjectBox entities (`Recipe`, `MealEntry`), `ObjectBox` wrapper, `initialization.dart`
      (GetIt registration), local repositories, first-launch seed of sample recipes.
- [ ] **3. Recipe Book** — `RecipeBookCubit`: load, search, meal-type filter → grid from DB.
- [ ] **4. Teach Your Kitchen** — `OnboardingCubit`: pills/steppers state, kcal calculator helper, save Recipe,
      optional photo via image_picker. First-launch routing (onboarding if Recipe Book empty).
- [ ] **5. Today** — `TodayCubit`: entries for today (stream from ObjectBox), total ring, badges, gentle note.
- [ ] **6. Log a Meal** — `LogMealCubit`: search + chips → one-tap log; "Same as yesterday's <meal>".
      Voice & photo buttons present (photo → Correction; voice stubbed or basic speech_to_text match).
- [ ] **7. Honest Confidence** — `CorrectionCubit`: range + confidence bar, one question adjusts range,
      save confirms entry and writes/updates Recipe.
- [ ] **8. Weekly Trends** — `TrendsCubit`: 7-day totals, sage/mustard bars vs typical, narrative text.
- [ ] **9. Polish & tests** — Hero transitions, reduced-motion, bloc_test for each cubit, calculator unit tests.

## Phase 2+ (later)
Backend (Node/Express + MySQL, JWT), remote repositories + sync queue, server-side vision-LLM estimates,
real voice pipeline, FCM gentle reminders, crash reporting, home-screen widget.

## Progress log
<!-- YYYY-MM-DD — step — note -->
- 2026-09-26 — Step 0 — Static TTFs (Fraunces 400/500/600 + 400/500 italic, Work Sans 400–700) in
  `assets/fonts/`; theme maps tokens onto Material 3 `ColorScheme` + `TextTheme`; `AppRadius` shape tokens;
  `TodayPage` is a placeholder. `flutter analyze` clean, smoke test passes.
- 2026-09-26 — Step 1 — `HomeShell` (IndexedStack tabs Today / Recipes / Trends, custom `AppBottomNav`,
  FAB on Today only) + pushed routes `/onboarding`, `/correction`; Log a Meal is a modal sheet. Wireframe's
  Recipe Book back arrow dropped (it's a tab). App opens on Onboarding to mimic first launch (Step 4 makes it
  conditional). All data from `lib/sample_data.dart` — **delete it in Step 2+** as cubits replace it.
  Recipe Book search/filter and all selectors work with local `setState` (moves to cubits later).
  Tests load the real fonts (block test font exaggerates widths); every screen passes at 390×844 with 1.3×
  text, and was checked at 2.0×.
