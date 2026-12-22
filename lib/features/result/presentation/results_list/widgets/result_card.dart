import 'package:exam_app_elevate/core/constants/app_assets.dart';
import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final ExamAttemptEntity attempt;
  final VoidCallback onTap;

  const ResultCard({super.key, required this.attempt, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        onTap: onTap,
        leading: Image.asset(AppAssets.examIcon, width: 60, height: 71),
        title: Text(attempt.examTitle, style: textTheme.bodyMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${attempt.result.total} ${AppStrings.questions}',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Text(
              '${attempt.result.correct} ${AppStrings.correctAnswersIn} '
                  '${attempt.timeTakenMinutes} ${AppStrings.min}',
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.blueBase,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        trailing: Text(
          '${attempt.durationMinutes} ${AppStrings.minutes}',
          style: textTheme.bodySmall,
        ),
      ),
    );
  }
}