import 'package:exam_app_elevate/core/constants/app_colors.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_questions_args.dart';
import 'package:exam_app_elevate/features/exam/data/models/start_exam_args.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/widgets/exam_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StartExamView extends StatelessWidget {
  final StartExamArgs args;

  const StartExamView({super.key, required this.args});

  ExamEntity get exam => args.exam;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ExamCard(exam: exam, onTap: () {}),
            ),
            const Divider(color: AppColors.blue10, thickness: 0.5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.instructions, style: textTheme.titleLarge),
                  const SizedBox(height: 12),
                  for (final item in AppStrings.examInstructions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('•  '),
                          Expanded(
                            child: Text(item, style: textTheme.bodySmall),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.push(
                        AppRoutes.exam,
                        extra: ExamQuestionsArgs(exam: exam, subjectName: args.subjectName),
                      ),
                      child: const Text(AppStrings.start),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
