import 'package:flutter/material.dart';

class ScoreLegendItem extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const ScoreLegendItem({
    super.key,
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w500),
          ),
        ),
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
          child: Text(
            '$count',
            style: TextStyle(color: color, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
