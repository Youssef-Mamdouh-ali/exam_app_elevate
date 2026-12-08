import 'package:exam_app_elevate/core/constants/app_assets.dart';
import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';

class ExamCard extends StatelessWidget {
  final ExamEntity exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        leading: Image.asset(AppAssets.examIcon, width: 60, height: 71),
        onTap: onTap,
        title: Text(exam.title, style: textTheme.bodyMedium),
        subtitle: Text(
          '${exam.numberOfQuestions} ${AppStrings.question}',
          style: textTheme.bodySmall,
        ),
        trailing: Text(
          '${exam.duration} ${AppStrings.minutes}',
          style: textTheme.bodySmall?.copyWith(color: AppColors.blueBase),
        ),
      ),
    );
  }
}
