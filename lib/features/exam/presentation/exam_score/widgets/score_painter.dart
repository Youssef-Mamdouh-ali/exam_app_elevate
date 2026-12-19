import 'dart:math' as math;

import 'package:exam_app_elevate/core/constants/app_colors.dart';

import 'package:flutter/material.dart';

class ScorePainter extends CustomPainter {
  final double correctRatio;
  ScorePainter({required this.correctRatio});

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 5.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    const start = -math.pi / 2;
    final correctSweep = 2 * math.pi * correctRatio;
    final incorrectSweep = 2 * math.pi - correctSweep;

    if (correctSweep > 0) {
      paint.color = AppColors.blueBase;
      canvas.drawArc(arcRect, start, correctSweep, false, paint);
    }

    if (incorrectSweep > 0) {
      paint.color = AppColors.error;
      canvas.drawArc(
        arcRect,
        start + correctSweep,
        incorrectSweep,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant ScorePainter old) =>
      old.correctRatio != correctRatio;
}
