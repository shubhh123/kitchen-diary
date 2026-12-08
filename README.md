# Kitchen Diary

A Flutter calorie tracker that **learns your own kitchen**.

Most calorie apps guess home-cooked Indian food from a generic database, and the guesses are often far off: one roti with a spoon of ghee isn't the same as a restaurant roti. Kitchen Diary works differently. You teach it your everyday dishes once (flour, oil or ghee, portion size), and after that, logging them takes one tap.

> **Status: in progress.** All six screens are built with sample data. Local storage, Cubits and the logging flows come next. See [the build plan](docs/BUILD_PLAN.md).

## Features

| Screen | What it does |
|---|---|
| **Teach Your Kitchen** | Teach a dish once: flour, ghee or oil per piece, size and typical count. |
| **Today** | The day's entries, a progress ring against your typical intake, and gentle notes. |
| **Log a Meal** | Fast paths: voice, photo, "same as yesterday's lunch", or search your Recipe Book. |
| **Recipe Book** | Your own dishes, searchable and filterable by meal type. |
| **Honest Confidence** | For unknown dishes, shows a calorie *range* and a confidence level instead of a falsely precise number, and asks one question only when it matters. |
| **Weekly Trends** | Earth-toned weekly bars, with no red/green pass-fail and no streaks. |

## Design principles

- **Honest numbers.** Estimates are shown as ranges with a confidence level.
- **No shame.** No red warnings, no streaks; weekly view by default and gentle wording.
- **Works offline.** Fonts are bundled, and Phase 1 needs no backend.
- **Warm editorial look.** Fraunces for headings and numbers, Work Sans for the interface, and a muted earthy palette.

## Tech stack

- **Flutter / Dart 3**
- **State management:** BLoC / Cubit (`flutter_bloc`), with states extending `Equatable`
- **Dependency injection:** `get_it`
- **Storage (next step):** ObjectBox, with local repositories behind interfaces
- **Architecture:** feature-first folders, each with its own page, cubit and repository

## Project structure

```
lib/
  app.dart, main.dart          # app entry, theme, routes
  home/                        # tab shell: Today / Recipes / Trends
  onboarding/                  # Teach Your Kitchen
  today/                       # Today screen
  log_meal/                    # Log a Meal bottom sheet
  recipe_book/                 # Recipe Book
  correction/                  # Honest Confidence
  trends/                      # Weekly Trends
  reusable_widgets/            # theme, colours, text styles, shared widgets
  routing/                     # named routes
```

## Run it

```bash
flutter pub get
flutter run
flutter test
```

## Docs

- [Product spec](docs/PRODUCT_SPEC.md): screens, design system and product rules
- [Architecture](docs/ARCHITECTURE.md): folders, Cubit patterns and data model
- [Build plan](docs/BUILD_PLAN.md): step-by-step plan and progress log
- [Code style](docs/CODE_STYLE.md): readability rules used throughout the code

## Roadmap

1. Local storage with ObjectBox, and Cubits for each screen
2. Teach-a-dish flow saving real recipes, and one-tap logging
3. Honest Confidence corrections that update the Recipe Book
4. Weekly Trends from real data, plus tests for every Cubit
5. Later: backend sync, photo-based estimates, voice logging and gentle reminders

---

Built by [Shubham Bidarahalli](https://github.com/shubhh123).
