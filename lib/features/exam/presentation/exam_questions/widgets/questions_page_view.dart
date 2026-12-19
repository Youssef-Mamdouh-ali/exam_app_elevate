import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/question_page.dart';
import 'package:flutter/material.dart';

class QuestionsPageView extends StatelessWidget {
  const QuestionsPageView({
    super.key,
    required this.controller,
    required this.questions,
    required this.onPageChanged,
  });

  final PageController controller;
  final List<QuestionEntity> questions;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      onPageChanged: onPageChanged,
      itemCount: questions.length,
      itemBuilder: (_, i) => QuestionPage(question: questions[i]),
    );
  }
}
