import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calorie_tracker/app.dart';

// The Today tree animates forever, so use timed pumps instead of pumpAndSettle.
Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

// Tests render with a block font unless real fonts are loaded; load ours so
// layout checks measure text the way a device does.
Future<void> loadAppFonts() async {
  await _loadFont('Fraunces', [
    'Fraunces-400.ttf',
    'Fraunces-400Italic.ttf',
    'Fraunces-500.ttf',
    'Fraunces-500Italic.ttf',
    'Fraunces-600.ttf',
  ]);
  await _loadFont('WorkSans', [
    'WorkSans-400.ttf',
    'WorkSans-500.ttf',
    'WorkSans-600.ttf',
    'WorkSans-700.ttf',
  ]);
}

Future<void> _loadFont(String family, List<String> fileNames) async {
  final FontLoader loader = FontLoader(family);
  for (final String fileName in fileNames) {
    loader.addFont(rootBundle.load('assets/fonts/$fileName'));
  }
  await loader.load();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('first launch shows onboarding; saving lands on Today', (
    tester,
  ) async {
    await tester.pumpWidget(const KitchenDiaryApp());
    expect(find.text('Teach us your roti.'), findsOneWidget);

    await tester.tap(find.text('Save to my Recipe Book'));
    await settle(tester);

    expect(find.text('Today’s entries'), findsOneWidget);
  });

  testWidgets('Today → Log a Meal → Snap a photo opens Correction', (
    tester,
  ) async {
    await tester.pumpWidget(const KitchenDiaryApp());
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    await tester.tap(find.byType(FloatingActionButton));
    await settle(tester);
    expect(find.text('What did you eat?'), findsOneWidget);

    await tester.tap(find.text('Snap a photo'));
    await settle(tester);
    expect(find.text('380–460 kcal'), findsOneWidget);
  });

  testWidgets('bottom nav switches tabs and Recipe Book filters', (
    tester,
  ) async {
    await tester.pumpWidget(const KitchenDiaryApp());
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    await tester.tap(find.text('Recipes'));
    await settle(tester);
    expect(find.text('Your Recipe Book'), findsOneWidget);

    await tester.tap(find.text('Breakfast'));
    await settle(tester);
    expect(find.text('Poha'), findsOneWidget);
    expect(find.text('Curd Rice'), findsNothing);

    await tester.tap(find.text('Trends'));
    await settle(tester);
    expect(find.text('Your Week'), findsOneWidget);
  });

  testWidgets('every screen lays out at phone size with larger text', (
    tester,
  ) async {
    phoneSize(tester);
    await tester.pumpWidget(const KitchenDiaryApp());
    await settle(tester); // Onboarding
    await tester.tap(find.byTooltip('Close'));
    await settle(tester); // Today
    for (final tab in ['Recipes', 'Trends', 'Today']) {
      await tester.tap(find.text(tab));
      await settle(tester);
    }
    await tester.tap(find.byType(FloatingActionButton));
    await settle(tester); // Log a Meal sheet
    await tester.tap(find.text('Snap a photo'));
    await settle(tester); // Correction
    expect(tester.takeException(), isNull);
  });
}

void phoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}
