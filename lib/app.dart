import 'package:flutter/material.dart';

import 'reusable_widgets/app_theme.dart';
import 'routing/app_routes.dart';

class KitchenDiaryApp extends StatelessWidget {
  const KitchenDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kitchen Diary',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Mimics first launch: stack is [home, onboarding], so Save/Close land on Today.
      // Step 4 makes this conditional on an empty Recipe Book.
      initialRoute: AppRoutes.onboarding,
      routes: AppRoutes.routes,
    );
  }
}
