# Kitchen Diary — Architecture

## Patterns

| Pattern | In Kitchen Diary |
|---|---|
| Feature-first folders, each with its own page, cubit and repositories | `lib/recipe_book/`, `lib/today/`, … |
| **Cubit** (not event-based Bloc) with an abstract state and subclasses | `RecipeBookState` → `RecipeBookLoading` / `RecipeBookLoaded` / `RecipeBookFailure` |
| Pages wrap themselves in `BlocProvider` and use `BlocBuilder` / `BlocConsumer` | Every feature page |
| Local / remote repository split | Local (ObjectBox) only in Phase 1; remote (Dio) added when a backend exists |
| One ObjectBox wrapper holding all boxes, registered in **GetIt** | `lib/objectboxentities/objectbox.dart`, `lib/initialization.dart` |
| Shared widgets, colours and text styles in one place | `lib/reusable_widgets/` |
| Named routes for full-screen flows only | `lib/routing/app_routes.dart` (tabs live in `HomeShell`) |

## Rules

1. **snake_case file and folder names** (Dart lint default).
2. **States extend `Equatable`** → fewer redundant rebuilds, easy to test.
3. **State classes in a `part` file** (`recipe_book_state.dart`), not at the bottom of the cubit file.
4. **Repositories injected via the constructor** (resolved from GetIt at the page), not created inside the
   cubit, so cubits are unit-testable with fakes. Example: `RecipeBookCubit(GetIt.I<RecipeRepositoryLocal>())`.
5. **No `print`**: use `debugPrint` / `dart:developer log`. No secrets or tokens in source.
6. **ObjectBox entities stay persistence-only**; cubits emit them directly in Phase 1, with no separate domain
   layer until a remote API shape diverges.

## Folder layout (target)

```
lib/
  main.dart                     # init → runApp(KitchenDiaryApp)
  app.dart                      # MaterialApp, theme, routes
  app_configuration.dart        # singleton runtime config
  initialization.dart           # open ObjectBox, register GetIt singletons, seed data
  routing/app_routes.dart       # '/', '/onboarding', '/correction' (tabs & sheet are not routes)
  home/home_shell.dart          # bottom-nav shell: Today / Recipes / Trends + FAB
  sample_data.dart              # Step 1 only — removed as cubits take over
  objectboxentities/
    objectbox.dart              # Store + Box<T> wrapper
    recipe.dart
    meal_entry.dart
    calibration_answer.dart     # Phase 2 (schema reserved now)
  objectbox.g.dart              # generated
  reusable_widgets/
    app_colors.dart  app_text_styles.dart  app_theme.dart (+ AppRadius)
    app_bottom_nav.dart  bottom_action_bar.dart  app_chip.dart  app_search_field.dart
    has_label.dart  pill_selector.dart  stepper_field.dart  entry_badge.dart  icon_tile.dart  progress_ring.dart
  onboarding/     onboarding_cubit.dart  onboarding_state.dart  onboarding_page.dart
  today/          today_cubit.dart  today_state.dart  today_page.dart
                  meal_entry_repository_local.dart
  log_meal/       log_meal_cubit.dart  log_meal_state.dart  log_meal_sheet.dart (showLogMealSheet)
  recipe_book/    recipe_book_cubit.dart  recipe_book_state.dart  recipe_book_page.dart
                  recipe_repository_local.dart
  correction/     correction_cubit.dart  correction_state.dart  correction_page.dart
  trends/         trends_cubit.dart  trends_state.dart  trends_page.dart
```

Shared repositories live in the feature that owns the data (`recipe_book/recipe_repository_local.dart`)
and are used by others via GetIt.

## Data model (Phase 1)

```
Recipe
  id (ObjectBox @Id int)
  name                 "Roti & Dal"
  mealType             breakfast | lunch | dinner | snack   (stored as String)
  kcalPerPortion       int
  portionLabel         "your plate", "3 idlis"
  isCalibrated         bool
  photoPath            String?   (local file)
  calibrationJson      String?   (answers used to compute kcal, e.g. flour/fatTsp/size/count)
  createdAt, updatedAt DateTime

MealEntry
  id
  recipe               ToOne<Recipe>   (null for a pure estimate)
  name                 String          (copied, so history survives recipe edits)
  loggedAt             DateTime
  kcalMin, kcalMax     int             (equal when calibrated)
  confidence           double 0..1
  source               recipeBook | repeat | voice | photo | manual
  status               confirmed | estimated
  photoPath            String?

CalibrationAnswer      (Phase 2/3 — personalization log)
  id, recipe ToOne, questionKey, answer, answeredAt
```

Trends are **derived** from `MealEntry` (sum per day, compare to a user "typical" value) — no table.

"Typical" daily kcal (`~1,800 typical`) is a user setting (stored via shared_preferences or a
`UserSettings` entity), shown as context, **never** as a pass/fail target.

## Phase 1 estimation (no AI)
- Onboarding computes `kcalPerPortion` from the answers with a small local lookup table
  (flour kcal per size + fat tsp × ~40 kcal) in a pure Dart helper — unit-testable.
- "Snap a photo" in Phase 1 = pick/take a photo + choose a dish or type a name → a **placeholder range**
  and the one clarifying question; saving writes/updates a Recipe. Real vision estimate arrives in Phase 2.
- "Say it" in Phase 1 = on-device `speech_to_text` → fuzzy match against Recipe names; no match → search.

## Dependencies (Phase 1 — add only when the step needs them)
`flutter_bloc`, `equatable`, `get_it`, `objectbox` + `objectbox_flutter_libs` (+ `objectbox_generator`,
`build_runner` dev), `path_provider`, `intl`, `shared_preferences`, `image_picker`.
Fonts bundled as assets (Fraunces, Work Sans) for offline use. Dev: `bloc_test`, `mocktail`.
Later: `dio`, `connectivity_plus`, `flutter_secure_storage`, `speech_to_text`, `flutter_image_compress`,
`home_widget`, Firebase.

DB choice: **ObjectBox** (fast, offline-first; Drift was the alternative). Revisit only if
relational queries get painful.

## Widget conventions (from Step 1)
- Readability rules live in `README.md` (Code style section).
- Feature-only widgets go in `<feature>/widgets/`; anything used by 2+ features goes in `reusable_widgets/`.
- Selectable controls expose `Semantics(selected: …)`; icon-only buttons always have a `tooltip`.
- Decorative art is wrapped in `ExcludeSemantics` and respects `MediaQuery.disableAnimationsOf`.
- Widget tests call `loadAppFonts()` and use timed pumps (Today's tree animates forever, so no `pumpAndSettle`).
