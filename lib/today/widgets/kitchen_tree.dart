import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../reusable_widgets/app_colors.dart';

/// Decorative swaying tree behind the Today header (aesthetic only).
/// Drawn from the wireframe's SVG. Stays still when the phone's
/// "reduce motion" setting is on.
class KitchenTree extends StatefulWidget {
  const KitchenTree({super.key});

  @override
  State<KitchenTree> createState() => _KitchenTreeState();
}

class _KitchenTreeState extends State<KitchenTree>
    with SingleTickerProviderStateMixin {
  // `late` = "assigned in initState, before it's ever used".
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // Goes 0.0 → 1.0 every 6 seconds; the painter turns that into a sway.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: IgnorePointer(
        child: Opacity(
          opacity: 0.24,
          child: CustomPaint(
            size: const Size(240, 260),
            painter: _TreePainter(animation: _controller),
          ),
        ),
      ),
    );
  }
}

/// A filled circle, in the wireframe SVG's 240×260 coordinate space.
class _Circle {
  const _Circle(this.x, this.y, this.radius);

  final double x;
  final double y;
  final double radius;
}

/// One leafy blob that sways around its [pivot] (where it meets its branch).
class _LeafCluster {
  const _LeafCluster({
    required this.pivot,
    required this.leaves,
    required this.swayCenterDegrees,
    required this.swayPhase,
    this.berry,
  });

  final Offset pivot;
  final List<_Circle> leaves;

  /// The resting angle the cluster sways around.
  final double swayCenterDegrees;

  /// Offsets the timing so the clusters don't move in sync.
  final double swayPhase;

  /// Optional little mustard dot.
  final _Circle? berry;

  static const double _swayAmountDegrees = 3;

  /// Current rotation in radians for animation progress 0.0 – 1.0.
  double angleAt(double progress) {
    final double wave = math.sin(2 * math.pi * progress + swayPhase);
    final double degrees = swayCenterDegrees + _swayAmountDegrees * wave;
    return degrees * math.pi / 180;
  }
}

class _TreePainter extends CustomPainter {
  // Passing the animation as `repaint` redraws the tree on every tick.
  _TreePainter({required this.animation}) : super(repaint: animation);

  final Animation<double> animation;

  static const List<_LeafCluster> _clusters = [
    _LeafCluster(
      pivot: Offset(118, 95),
      leaves: [
        _Circle(118, 85, 30),
        _Circle(95, 100, 22),
        _Circle(140, 100, 22),
        _Circle(118, 110, 26),
      ],
      berry: _Circle(128, 80, 5),
      swayCenterDegrees: 0,
      swayPhase: 0,
    ),
    _LeafCluster(
      pivot: Offset(66, 118),
      leaves: [
        _Circle(60, 108, 26),
        _Circle(42, 122, 18),
        _Circle(70, 132, 20),
      ],
      berry: _Circle(48, 108, 4),
      swayCenterDegrees: -1,
      swayPhase: 1.9,
    ),
    _LeafCluster(
      pivot: Offset(172, 112),
      leaves: [
        _Circle(178, 100, 24),
        _Circle(196, 116, 18),
        _Circle(168, 128, 20),
      ],
      swayCenterDegrees: 1,
      swayPhase: 3.1,
    ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    _paintBranches(canvas);
    for (final _LeafCluster cluster in _clusters) {
      _paintCluster(canvas, cluster);
    }
  }

  void _paintBranches(Canvas canvas) {
    final Paint branchPaint = Paint();
    branchPaint.color = AppColors.treeGreenDeep;
    branchPaint.style = PaintingStyle.stroke;
    branchPaint.strokeWidth = 4;
    branchPaint.strokeCap = StrokeCap.round;

    // Each branch is one curve copied from the SVG (start point + curve).
    _paintCurve(canvas, branchPaint, 120, 260, [118, 225, 122, 205, 119, 185]);
    _paintCurve(canvas, branchPaint, 119, 188, [98, 178, 80, 155, 66, 118]);
    _paintCurve(canvas, branchPaint, 119, 183, [142, 172, 160, 148, 172, 112]);
    _paintCurve(canvas, branchPaint, 120, 175, [117, 150, 122, 120, 118, 95]);
  }

  void _paintCurve(
    Canvas canvas,
    Paint paint,
    double startX,
    double startY,
    List<double> curve,
  ) {
    final Path path = Path();
    path.moveTo(startX, startY);
    path.cubicTo(curve[0], curve[1], curve[2], curve[3], curve[4], curve[5]);
    canvas.drawPath(path, paint);
  }

  void _paintCluster(Canvas canvas, _LeafCluster cluster) {
    final Paint shadowPaint = Paint();
    shadowPaint.color = AppColors.treeGreenDeep;
    final Paint leafPaint = Paint();
    leafPaint.color = AppColors.treeGreen;
    final Paint berryPaint = Paint();
    berryPaint.color = AppColors.mustard;

    // Rotate the canvas around the pivot, draw, then undo the rotation.
    canvas.save();
    canvas.translate(cluster.pivot.dx, cluster.pivot.dy);
    canvas.rotate(cluster.angleAt(animation.value));
    canvas.translate(-cluster.pivot.dx, -cluster.pivot.dy);

    // Darker copy slightly offset = soft shadow, then the leaves on top.
    for (final _Circle leaf in cluster.leaves) {
      canvas.drawCircle(
        Offset(leaf.x + 3, leaf.y + 4),
        leaf.radius,
        shadowPaint,
      );
    }
    for (final _Circle leaf in cluster.leaves) {
      canvas.drawCircle(Offset(leaf.x, leaf.y), leaf.radius, leafPaint);
    }

    final _Circle? berry = cluster.berry;
    if (berry != null) {
      canvas.drawCircle(Offset(berry.x, berry.y), berry.radius, berryPaint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_TreePainter oldPainter) {
    return false; // Repaints come from `repaint: animation` instead.
  }
}
