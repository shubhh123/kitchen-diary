import 'dart:ui';

import 'package:flutter/material.dart';

import '../../reusable_widgets/app_colors.dart';
import '../../reusable_widgets/app_text_styles.dart';
import '../../reusable_widgets/app_theme.dart';

/// Dashed "Add a photo (optional)" area. Not tappable yet — Step 4 wires image_picker.
class PhotoDropZone extends StatelessWidget {
  const PhotoDropZone({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: AppColors.terracottaWash,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.photo_camera_outlined,
              size: 26,
              color: AppColors.terracotta,
            ),
            const SizedBox(height: 8),
            Text(
              'Add a photo (optional)',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.terracotta,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Flutter has no built-in dashed border, so we draw one:
/// walk along the rounded rectangle and draw a short piece every few pixels.
class _DashedBorderPainter extends CustomPainter {
  static const double _dashLength = 6;
  static const double _gapLength = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint();
    paint.color = AppColors.terracottaSoft;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 1.5;

    final Path outline = Path();
    outline.addRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size, // a rectangle covering the whole widget
        const Radius.circular(AppRadius.card),
      ),
    );

    for (final PathMetric edge in outline.computeMetrics()) {
      double distance = 0;
      while (distance < edge.length) {
        final Path dash = edge.extractPath(distance, distance + _dashLength);
        canvas.drawPath(dash, paint);
        distance = distance + _dashLength + _gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldPainter) {
    return false; // Nothing changes, so never redraw.
  }
}
