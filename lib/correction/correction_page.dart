import 'package:flutter/material.dart';

import '../reusable_widgets/app_colors.dart';
import '../reusable_widgets/app_text_styles.dart';
import '../reusable_widgets/app_theme.dart';
import '../reusable_widgets/bottom_action_bar.dart';
import '../routing/app_routes.dart';
import 'correction_options.dart';
import 'widgets/choice_list.dart';
import 'widgets/confidence_bar.dart';

/// Honest confidence: a range, why it's uncertain, and exactly one question.
/// Static until Step 7 adds CorrectionCubit
/// (the answer narrows the range, saving teaches the Recipe Book).
class CorrectionPage extends StatefulWidget {
  const CorrectionPage({super.key});

  @override
  State<CorrectionPage> createState() => _CorrectionPageState();
}

class _CorrectionPageState extends State<CorrectionPage> {
  OilAmount _selectedOil = OilAmount.moderate;

  // ---------------- Actions ----------------

  void _onOilChanged(OilAmount newAmount) {
    setState(() {
      _selectedOil = newAmount;
    });
  }

  void _goBack() {
    Navigator.of(context).pop();
  }

  /// Closes every screen above Today (the first route in the stack).
  void _closeToToday() {
    Navigator.of(context).popUntil(ModalRoute.withName(AppRoutes.home));
  }

  void _save() {
    // Step 7: save the entry and teach the Recipe Book first.
    _closeToToday();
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
            Expanded(child: _buildContent()),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        label: 'Save & remember for next time',
        footnote: 'This teaches your Recipe Book — next time it’s one tap.',
        onPressed: _save,
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            onPressed: _goBack,
            icon: const Icon(Icons.chevron_left, color: AppColors.inkSoft),
          ),
          const Expanded(
            child: Text(
              'CONFIRM YOUR MEAL',
              style: AppTextStyles.overline,
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            tooltip: 'Close',
            onPressed: _closeToToday,
            icon: const Icon(Icons.close, size: 18, color: AppColors.inkSoft),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        12,
        AppTheme.screenPadding,
        12,
      ),
      children: [
        const _DishPhoto(dishName: 'Mixed Veg Curry + Rice'),
        const SizedBox(height: 16),
        _buildEstimateCard(),
        const SizedBox(height: 22),
        Text(
          'Help me get this right',
          style: AppTextStyles.sectionTitle.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 4),
        const Text(
          'About how much oil or ghee went in?',
          style: AppTextStyles.subtitle,
        ),
        const SizedBox(height: 12),
        ChoiceList<OilAmount>(
          options: OilAmount.values,
          selectedOption: _selectedOil,
          onChanged: _onOilChanged,
        ),
      ],
    );
  }

  Widget _buildEstimateCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.paper,
        border: Border.all(color: AppColors.hairline),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('380–460 kcal', style: AppTextStyles.pageHeadline),
          SizedBox(height: 6),
          Text(
            'Medium confidence — mixed dishes are the trickiest to guess.',
            style: AppTextStyles.subtitle,
          ),
          SizedBox(height: 14),
          ConfidenceBar(value: 0.55),
        ],
      ),
    );
  }
}

/// Placeholder for the captured photo (Step 7), with the dish name on top.
class _DishPhoto extends StatelessWidget {
  const _DishPhoto({required this.dishName});

  final String dishName;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      decoration: BoxDecoration(
        color: AppColors.mustardWash,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Stack(
        children: [
          const Center(
            child: Icon(
              Icons.photo_camera_outlined,
              size: 30,
              color: AppColors.mustard,
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 12,
            // Align makes the dark label hug the text instead of
            // stretching across the photo; long names wrap.
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.photoLabel,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  dishName,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.paper,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
