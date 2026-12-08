# Code style: keep it easy to read

The goal: anyone opening a file should understand it **top to bottom without
decoding syntax**. When there's a short clever way and a slightly longer obvious
way, we pick the obvious way.

### 1. Name your actions — no logic squeezed into widget arguments

Anything that *does* something (changes state, navigates) is a **named method**,
and the widget just points at it.

```dart
// ❌ Before — what does (f) mean? what runs when?
PillSelector<FlourType>(
  options: FlourType.values,
  selected: _flour,
  labelOf: (f) => f.label,
  onSelected: (f) => setState(() => _flour = f),
)

// ✅ After
PillSelector<FlourType>(
  options: FlourType.values,
  selectedOption: _selectedFlour,
  onChanged: _onFlourChanged,
)

void _onFlourChanged(FlourType newFlour) {
  setState(() {
    _selectedFlour = newFlour;
  });
}
```

Notes:

- `onChanged: _onFlourChanged` (no brackets) means *"call this method later,
  when the user taps"*. With brackets it would run immediately — don't do that.
- The selector no longer needs `labelOf`, because every option enum implements
  [`HasLabel`](../lib/reusable_widgets/has_label.dart), so the widget reads
  `option.label` itself.
- `PillSelector<FlourType>` reads as *"a pill selector for FlourType values"*.

In a `StatelessWidget` (no `setState`, and methods need the `context`), wrap the
call in a small block:

```dart
onTap: () {
  _closeSheet(context);
},
```

### 2. Keep `=>` for one-line answers, not actions

`=>` is shorthand for `{ return …; }`. Use it only when a function simply
**returns a value** and fits on one line:

```dart
int get _rowCount => (recipes.length / 2).ceil();                          // ✅ returns a value
State<OnboardingPage> createState() => _OnboardingPageState();              // ✅ standard Flutter

onTap: () => setState(() => _oil = amount),                                 // ❌ an action
```

### 3. `if` / `else` instead of chained `? :`

A single `condition ? a : b` is fine. Anything more becomes plain `if`:

```dart
// ❌  value < 0.4 ? 'low' : value < 0.75 ? 'medium' : 'high'

// ✅
if (value < 0.4) {
  return 'low';
} else if (value < 0.75) {
  return 'medium';
} else {
  return 'high';
}
```

For widget styles that change when selected, set defaults and override once:

```dart
Color textColor = AppColors.inkSoft;
if (isSelected) {
  textColor = AppColors.terracotta;
}
```

### 4. Build lists step by step

When a list of widgets needs conditions or loops, build it with `.add()` instead
of `...[ ]` spreads or `for`/`if` tricks inside `children:`:

```dart
final List<Widget> children = [];
if (showCheck) {
  children.add(Icon(Icons.check, size: 11, color: color));
  children.add(const SizedBox(width: 4));
}
children.add(Text(label));
return Row(children: children);
```

Same for filtering data — a plain loop instead of chained `.where().map()`:

```dart
for (final SampleRecipe recipe in sampleRecipes) {
  if (matchesFilter && matchesSearch) {
    matches.add(recipe);
  }
}
```

### 5. Small classes over tuples and pattern matching

No records like `(double, double, double)` and no `case (final x, …)` patterns.
Make a tiny class with named fields (`_Circle(x, y, radius)`) and use a normal
`if (berry != null)` check.

### 6. Variants are an enum + `switch`

One widget with a `type`, not several constructors with initializer lists:

```dart
EntryBadge(type: BadgeType.recipeBook)
EntryBadge(type: BadgeType.estimated)
EntryBadge(type: BadgeType.calibrated)
```

### 7. Names that explain themselves

| Kind | Pattern | Examples |
|---|---|---|
| true/false values | `isX`, `canX`, `showX` | `isSelected`, `isEstimated`, `canDecrease` |
| state fields | describe the value | `_selectedFlour`, `_rotiCount`, `_searchText` |
| user actions | `_onXChanged`, `_onXTapped`, or a verb | `_onFlourChanged`, `_decreaseGhee`, `_openCorrection` |
| UI pieces | `_buildX()` | `_buildTopBar()`, `_buildForm()` |
| display text | `…Text` | `valueText`, `kcalText` |

No single letters (`f`, `s`, `d`) and no `_` for parameters you use.

### 8. Page layout: Actions first, then UI

Stateful pages follow the same order, with section comments:

```dart
class _OnboardingPageState extends State<OnboardingPage> {
  // constants and state fields

  // ---------------- Actions ----------------
  void _onFlourChanged(...) { ... }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) { ... }
  Widget _buildTopBar() { ... }
}
```

Long `build` methods are split into `_buildX()` helpers so each piece fits on
one screen.

### Flutter/Dart syntax you'll still see (and what it means)

These are standard Flutter; we keep them but they can look odd at first.

| Syntax | Meaning |
|---|---|
| `const Text('Hi')` | Built once and reused — a free performance win for fixed widgets. |
| `String? footnote` | The value may be `null` (nothing). Check with `if (footnote != null)`. |
| `super.key` in a constructor | Passes the widget's optional key up to Flutter. Boilerplate. |
| `late AnimationController _controller;` | "Assigned in `initState` before first use." |
| `_name` | Leading underscore = private to this file. |
| `class Foo<T extends HasLabel>` | Works with any option type `T`, as long as it has a `label`. |
| `'$count items'`, `'${a.b} kcal'` | Put a value inside a string (`${}` when it's more than a name). |
| `Offset.zero & size` | A rectangle starting at the top-left with the given size. |
| `AppRoutes._();` | Private constructor — the class only holds constants; never create one. |

---

## Working on this project

- Colours only from `AppColors`, text styles only from `AppTextStyles`.
- No red/green pass-fail visuals or shaming copy (product rule).
- No `print` — use `debugPrint` while debugging and remove it before committing.
- After a change: `dart format lib test && flutter analyze && flutter test`.
