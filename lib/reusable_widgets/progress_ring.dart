import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Organic daily ring: one terracotta arc on a hairline track.
/// No threshold colors — going past "typical" simply fills the ring.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.progress,
    required this.child,
    this.size = 168,
    this.strokeWidth = 14,
  });

  /// 0.0 = empty ring, 1.0 = full ring. Values outside that range are capped.
  final double progress;

  /// What sits in the middle of the ring (usually the numbers).
  final Widget child;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final double cappedProgress = progress.clamp(0.0, 1.0);

    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _RingPainter(
          progress: cappedProgress,
          strokeWidth: strokeWidth,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress, required this.strokeWidth});

  final double progress;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius = size.shortestSide / 2 - strokeWidth;

    final Paint trackPaint = Paint();
    trackPaint.color = AppColors.hairline;
    trackPaint.style = PaintingStyle.stroke;
    trackPaint.strokeWidth = strokeWidth;

    final Paint progressPaint = Paint();
    progressPaint.color = AppColors.terracotta;
    progressPaint.style = PaintingStyle.stroke;
    progressPaint.strokeWidth = strokeWidth;
    progressPaint.strokeCap = StrokeCap.round;

    // Full grey circle first, then the coloured arc on top of it.
    canvas.drawCircle(center, radius, trackPaint);

    const double startAtTop = -math.pi / 2; // angles are in radians
    final double sweep = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAtTop,
      sweep,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldPainter) {
    return oldPainter.progress != progress ||
        oldPainter.strokeWidth != strokeWidth;
  }
}
