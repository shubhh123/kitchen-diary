import 'package:flutter/widgets.dart';

import '../correction/correction_page.dart';
import '../home/home_shell.dart';
import '../onboarding/onboarding_page.dart';

/// Named routes, registered on MaterialApp.
/// Today / Recipes / Trends are tabs inside [HomeShell], not routes.
/// "Log a Meal" is a modal bottom sheet, so it has no route either.
///
/// To open a screen: `Navigator.of(context).pushNamed(AppRoutes.correction);`
class AppRoutes {
  AppRoutes._(); // only static members; never create an AppRoutes object

  static const String home = '/';
  static const String onboarding = '/onboarding';
  static const String correction = '/correction';

  /// Route name → function that builds that screen.
  static Map<String, WidgetBuilder> get routes {
    return {
      home: _buildHome,
      onboarding: _buildOnboarding,
      correction: _buildCorrection,
    };
  }

  static Widget _buildHome(BuildContext context) {
    return const HomeShell();
  }

  static Widget _buildOnboarding(BuildContext context) {
    return const OnboardingPage();
  }

  static Widget _buildCorrection(BuildContext context) {
    return const CorrectionPage();
  }
}
