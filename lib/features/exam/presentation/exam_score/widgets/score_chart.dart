import 'package:flutter/material.dart';

import 'score_painter.dart';

class ScoreChart extends StatelessWidget {
  final int correct;
  final int total;
  final double size;

  const ScoreChart({
    super.key,
    required this.correct,
    required this.total,
    this.size = 120,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : correct / total;
    final percent = (ratio * 100).round();

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: ScorePainter(correctRatio: ratio),
        child: Center(
          child: Text(
            '$percent%',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
