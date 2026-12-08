import 'package:flutter/material.dart';

import '../reusable_widgets/app_chip.dart';
import '../reusable_widgets/app_colors.dart';
import '../reusable_widgets/app_search_field.dart';
import '../reusable_widgets/app_text_styles.dart';
import '../reusable_widgets/app_theme.dart';
import '../reusable_widgets/icon_tile.dart';
import '../routing/app_routes.dart';
import '../sample_data.dart';

/// Opens "What did you eat?" as a sheet sliding up from the bottom.
Future<void> showLogMealSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true, // lets the sheet grow taller than half the screen
    useSafeArea: true,
    builder: _buildSheet,
  );
}

Widget _buildSheet(BuildContext context) {
  return const LogMealSheet();
}

/// "What did you eat?" — fastest paths first, Recipe Book search below.
/// Static until Step 6 adds LogMealCubit; most options just close the sheet.
class LogMealSheet extends StatelessWidget {
  const LogMealSheet({super.key});

  // ---------------- Actions ----------------

  void _closeSheet(BuildContext context) {
    Navigator.of(context).pop();
  }

  void _snapPhoto(BuildContext context) {
    // Step 6/7: open the camera first. For now, go straight to Correction.
    final NavigatorState navigator = Navigator.of(context);
    navigator.pop(); // close the sheet
    navigator.pushNamed(AppRoutes.correction);
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    // Extra bottom space so the search field stays above the keyboard.
    final double keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppTheme.screenPadding,
        0,
        AppTheme.screenPadding,
        28 + keyboardHeight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTitleRow(context),
          const Text(
            'Choose whatever’s fastest right now.',
            style: AppTextStyles.subtitle,
          ),
          const SizedBox(height: 20),
          _LogOption(
            icon: Icons.mic_none,
            iconColor: AppColors.terracotta,
            iconBackground: AppColors.terracottaWash,
            title: 'Say it',
            subtitle: '“Two rotis and dal, like usual”',
            onTap: () {
              _closeSheet(context);
            },
          ),
          const SizedBox(height: 10),
          _LogOption(
            icon: Icons.photo_camera_outlined,
            iconColor: AppColors.mustard,
            iconBackground: AppColors.mustardWash,
            title: 'Snap a photo',
            subtitle: 'We’ll estimate it, honestly',
            onTap: () {
              _snapPhoto(context);
            },
          ),
          const SizedBox(height: 10),
          _LogOption(
            icon: Icons.history,
            iconColor: AppColors.sage,
            iconBackground: AppColors.sageWash,
            title: 'Same as yesterday’s lunch',
            subtitle: 'Idli & Sambar, 8:10 AM',
            onTap: () {
              _closeSheet(context);
            },
          ),
          _buildDividerWithText('or search your Recipe Book'),
          const AppSearchField(hintText: 'Search dishes…'),
          const SizedBox(height: 12),
          _buildSuggestionChips(context),
        ],
      ),
    );
  }

  Widget _buildTitleRow(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text('What did you eat?', style: AppTextStyles.sheetTitle),
        ),
        IconButton(
          tooltip: 'Close',
          onPressed: () {
            _closeSheet(context);
          },
          icon: const Icon(Icons.close, size: 18, color: AppColors.inkSoft),
        ),
      ],
    );
  }

  /// ─── text ─── line.
  Widget _buildDividerWithText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 16),
      child: Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              text,
              style: AppTextStyles.caption.copyWith(fontSize: 11),
            ),
          ),
          const Expanded(child: Divider()),
        ],
      ),
    );
  }

  Widget _buildSuggestionChips(BuildContext context) {
    final List<Widget> chips = [];
    for (final String suggestion in sampleSuggestions) {
      chips.add(
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: AppChip(
            label: suggestion,
            onTap: () {
              _closeSheet(context);
            },
          ),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: chips),
    );
  }
}

/// One tappable row: coloured icon tile, title, and a hint underneath.
class _LogOption extends StatelessWidget {
  const _LogOption({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.card),
      side: const BorderSide(color: AppColors.hairline),
    );

    return Material(
      color: AppColors.paper,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              IconTile(
                icon: icon,
                color: iconColor,
                background: iconBackground,
                size: 44,
                iconSize: 20,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.itemTitle),
                    const SizedBox(height: 2),
                    Text(subtitle, style: AppTextStyles.caption),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
