# Kitchen Diary — Product Spec (condensed)

Based on the Kitchen Diary product reference and wireframes (Sept 2026; 6 phone screens, 390×844).

> **Build note from the doc:** start building **without the backend**. Phase 1 is offline, local-only.

## One-line pitch
A calorie tracker that **learns the user's own kitchen** (home-cooked, recipe-variable Indian meals)
instead of relying on a generic nutrition database.

## Core pillars (what drives product decisions)
1. **Personal Recipe Book** — teach a dish once (ingredients, oil/ghee, portion), then logging it is one tap.
2. **Honest confidence** — unknown dishes show a **calorie range + confidence level**, never a falsely
   precise number. Ask **one** targeted question only when it matters. Corrections feed the Recipe Book.
3. **Frictionless logging** — voice, photo, "same as yesterday", search. (Home-screen widget later.)
4. **Anti-obsession design** — no red/green pass/fail, no streaks/shame, weekly granularity by default,
   gentle wording ("nothing to fix, just noting it").
5. **No dark patterns** — no ads mid-flow, no paywalled core features.
6. Later: community DB with provenance, adaptive macro depth, GLP-1 medication-aware mode.

## Screens (wireframe order)

| # | Screen | Wireframe file | Key content | Navigates to |
|---|--------|----------------|-------------|--------------|
| 1 | Teach Your Kitchen (Onboarding) | `Onboarding.dc.html` | "Step 2 of 3" progress bar; "Teach us your roti."; optional photo; Flour pills (Atta / Multigrain / Maida); Ghee-or-oil per roti stepper (tsp); Size pills (S/M/L); Typical count stepper; CTA **Save to my Recipe Book**; "You'll only teach this once." | Today (save / close) |
| 2 | Today (Home) | `Main.dc.html` | Date headline (Fraunces) + "Day 14 · 3 of 3 meals logged"; avatar initial; decorative swaying tree; progress ring "1,540 kcal · ~1,800 typical"; "Today's entries" cards (icon, name, time, kcal, badge); italic gentle note; FAB (+); bottom nav | FAB → Log a Meal; estimated entry → Correction; nav → Recipes / Trends |
| 3 | Log a Meal (bottom sheet) | `LogMeal.dc.html` | "What did you eat?"; 3 fast paths: **Say it** (voice), **Snap a photo**, **Same as yesterday's lunch**; divider "or search your Recipe Book"; search field; suggestion chips | Photo → Correction; others → Today |
| 4 | Recipe Book | `RecipeBook.dc.html` | "Your Recipe Book" / "18 dishes, tuned to your kitchen"; search; filter chips All / Breakfast / Lunch / Dinner / Snacks; 2-col grid cards (photo, name, "≈320 kcal · your plate", **Calibrated** badge); bottom nav | Today / Trends |
| 5 | Honest Confidence (Correction) | `Correction.dc.html` | Photo w/ dish label; **380–460 kcal**; "Medium confidence — mixed dishes are the trickiest to guess."; confidence bar (Low ↔ High); "Help me get this right" + one question (oil: A little ≤1 tsp / Moderate 1–2 tsp / Generous 2+ tsp); CTA **Save & remember for next time** | Back → Log a Meal; save/close → Today |
| 6 | Weekly Trends | `Trends.dc.html` | Earth-toned bars per day (sage = within typical range, mustard = a bit above, **never red**), legend, short non-judgmental narrative | Today / Recipes |

### Entry badges (Today)
- **Recipe Book** — sage, check icon → calibrated / verified entry.
- **Tap to confirm** — mustard, card border mustard → estimated entry; tap opens Correction.
- Estimated entries show a **range** (`380–460 kcal`); calibrated ones a single value (`240 kcal`).

## Design system — "Warm Editorial Journal"

Fonts: **Fraunces** (display: dates, titles, big numbers, italic notes) · **Work Sans** (body/UI).

| Token | Hex | Used for |
|---|---|---|
| cream | `#FAF6EF` | Screen background |
| paper | `#FFFDF9` | Card / surface |
| ink | `#2B2419` | Primary text |
| inkSoft | `#5C5346` | Secondary text |
| terracotta | `#A8522E` | Primary accent — CTAs, active nav, ring |
| terracottaSoft | `#E7B9A0` | Dashed photo-drop border (wireframe only) |
| terracottaWash | `#F3E4DA` | Accent wash / selected pill bg |
| sage | `#4F5B3E` | "Recipe Book / Calibrated" badges, "within range" |
| sageWash | `#E4E8DC` | Sage wash |
| mustard | `#9C6A1E` | "Estimated / Tap to confirm", "a bit above" |
| mustardWash | `#F3E3C4` | Mustard wash |
| hairline | `#E8DFCF` | Borders, dividers, ring track |
| treeGreen | `#3B5A33` | Decorative tree (Today only) |
| treeGreenDeep | `#27401F` | Decorative tree (Today only) |

Shape/spacing seen in wireframe: screen padding 24; cards radius 16, 1px hairline border; icon tiles
52×52 radius 12; pills radius 20; primary CTA height 50, fully rounded; bottom sheet top radius 28.

Principles: organic progress ring (no threshold colors); diary-page feel with food photos dominant;
Hero / implicit animations for a "turning a page" feel; progressive disclosure; respect reduced motion.

## Roadmap (from the doc)
- **Phase 1** — Recipe Book + manual logging, full UI, offline-first local DB. No AI. *(Backend later.)*
- **Phase 2** — Photo & voice logging via server-side vision LLM, honest-confidence UX, calibration loop.
- **Phase 3** — Personalized defaults from calibration history; GLP-1 mode (stretch).

Stack suggestions from the doc (Phase 1): flutter_bloc/Cubit, Drift **or** ObjectBox, get_it,
equatable, hydrated_bloc, dio, connectivity_plus, flutter_secure_storage, image_picker/camera +
flutter_image_compress. Later: Node/Express + MySQL, JWT, S3/R2, custom sync queue, FCM, Sentry/Crashlytics,
bloc_test/mocktail, PostHog, home_widget, speech_to_text.
