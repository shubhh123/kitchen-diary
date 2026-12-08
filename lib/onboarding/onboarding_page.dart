import 'package:flutter/material.dart';

import '../reusable_widgets/app_colors.dart';
import '../reusable_widgets/app_text_styles.dart';
import '../reusable_widgets/app_theme.dart';
import '../reusable_widgets/bottom_action_bar.dart';
import '../reusable_widgets/pill_selector.dart';
import '../reusable_widgets/stepper_field.dart';
import 'onboarding_options.dart';
import 'widgets/photo_drop_zone.dart';

/// "Teach us your roti." — calibrate one staple dish, once.
/// Selections live in local state until Step 4 adds OnboardingCubit and saving.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // Limits for the two +/− controls.
  static const double _gheeStepTsp = 0.5;
  static const double _maxGheeTsp = 4;
  static const int _minRotiCount = 1;
  static const int _maxRotiCount = 10;

  // What the user has chosen so far (starts with sensible defaults).
  FlourType _selectedFlour = FlourType.atta;
  double _gheeTsp = 1;
  RotiSize _selectedSize = RotiSize.medium;
  int _rotiCount = 2;

  // ---------------- Actions ----------------

  void _onFlourChanged(FlourType newFlour) {
    setState(() {
      _selectedFlour = newFlour;
    });
  }

  void _onSizeChanged(RotiSize newSize) {
    setState(() {
      _selectedSize = newSize;
    });
  }

  void _decreaseGhee() {
    setState(() {
      _gheeTsp = _gheeTsp - _gheeStepTsp;
    });
  }

  void _increaseGhee() {
    setState(() {
      _gheeTsp = _gheeTsp + _gheeStepTsp;
    });
  }

  void _decreaseRotiCount() {
    setState(() {
      _rotiCount = _rotiCount - 1;
    });
  }

  void _increaseRotiCount() {
    setState(() {
      _rotiCount = _rotiCount + 1;
    });
  }

  void _close() {
    Navigator.of(context).pop();
  }

  void _save() {
    // Step 4: save the recipe first. For now we just go back to Today.
    Navigator.of(context).pop();
  }

  // ---------------- Display helpers ----------------

  /// 1.0 → "1 tsp", 1.5 → "1.5 tsp"
  String get _gheeText {
    final bool isWholeNumber = _gheeTsp == _gheeTsp.roundToDouble();
    if (isWholeNumber) {
      return '${_gheeTsp.toInt()} tsp';
    }
    return '$_gheeTsp tsp';
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTopBar(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.screenPadding),
              child: _StepProgress(currentStep: 2, totalSteps: 3),
            ),
            Expanded(child: _buildForm()),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        label: 'Save to my Recipe Book',
        footnote: 'You’ll only teach this once.',
        onPressed: _save,
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppTheme.screenPadding, 12, 12, 0),
      child: Row(
        children: [
          const Expanded(
            child: Text('STEP 2 OF 3', style: AppTextStyles.overline),
          ),
          IconButton(
            tooltip: 'Close',
            onPressed: _close,
            icon: const Icon(Icons.close, size: 18, color: AppColors.inkSoft),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        20,
        AppTheme.screenPadding,
        12,
      ),
      children: [
        const Text('Teach us your roti.', style: AppTextStyles.screenTitle),
        const SizedBox(height: 10),
        const Text(
          'Every kitchen makes it a little differently. Dial yours in once — '
          'logging it takes one tap forever after.',
          style: AppTextStyles.bodyText,
        ),
        const SizedBox(height: 20),
        const PhotoDropZone(),
        const SizedBox(height: 22),
        _LabeledField(
          label: 'Flour',
          child: PillSelector<FlourType>(
            options: FlourType.values,
            selectedOption: _selectedFlour,
            onChanged: _onFlourChanged,
          ),
        ),
        _LabeledField(
          label: 'Ghee or oil, per roti',
          child: StepperField(
            valueText: _gheeText,
            subject: 'ghee amount',
            canDecrease: _gheeTsp > 0,
            canIncrease: _gheeTsp < _maxGheeTsp,
            onDecrease: _decreaseGhee,
            onIncrease: _increaseGhee,
          ),
        ),
        _LabeledField(
          label: 'Your usual size',
          child: PillSelector<RotiSize>(
            options: RotiSize.values,
            selectedOption: _selectedSize,
            onChanged: _onSizeChanged,
          ),
        ),
        _LabeledField(
          label: 'How many, typically',
          child: StepperField(
            valueText: '$_rotiCount',
            subject: 'usual count',
            canDecrease: _rotiCount > _minRotiCount,
            canIncrease: _rotiCount < _maxRotiCount,
            onDecrease: _decreaseRotiCount,
            onIncrease: _increaseRotiCount,
          ),
        ),
      ],
    );
  }
}

/// A small bold label with its control underneath.
class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.itemTitle.copyWith(fontSize: 13)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

/// Row of thin bars: filled up to the current step, grey after it.
class _StepProgress extends StatelessWidget {
  const _StepProgress({required this.currentStep, required this.totalSteps});

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final List<Widget> bars = [];
    for (int step = 1; step <= totalSteps; step++) {
      if (step > 1) {
        bars.add(const SizedBox(width: 6)); // gap between bars
      }

      Color barColor = AppColors.hairline;
      if (step <= currentStep) {
        barColor = AppColors.terracotta;
      }

      bars.add(
        Expanded(
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              color: barColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      );
    }

    // The "STEP x OF y" text already announces progress to screen readers.
    return ExcludeSemantics(child: Row(children: bars));
  }
}
