import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class QuestionProgress extends StatelessWidget {
  const QuestionProgress({
    super.key,
    required this.current,
    required this.total,
  });

  final int current; // 1-based
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '${AppStrings.questionProgress} $current ${AppStrings.of} $total',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: current / total,
          minHeight: 3,
          color: AppColors.blueBase,
          backgroundColor: AppColors.black10,
        ),
      ],
    );
  }
}
