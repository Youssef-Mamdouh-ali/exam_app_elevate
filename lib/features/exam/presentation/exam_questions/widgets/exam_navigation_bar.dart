import 'package:flutter/material.dart';

import 'back_exam_button.dart';
import 'next_exam_button.dart';

class ExamNavigationBar extends StatelessWidget {
  const ExamNavigationBar({
    super.key,
    required this.onBack,
    required this.onNext,
    required this.nextLabel,
  });

  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final String nextLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: BackExamButton(onPressed: onBack)),
        const SizedBox(width: 12),
        Expanded(
          child: NextExamButton(label: nextLabel, onPressed: onNext),
        ),
      ],
    );
  }
}
