import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/widgets/answer_option_tile.dart';
import 'package:flutter/material.dart';

class AnswerQuestionCard extends StatelessWidget {
  const AnswerQuestionCard({
    super.key,
    required this.question,
    required this.selectedKeys,
  });

  final QuestionEntity question;
  final List<String> selectedKeys;

  AnswerOptionStatus _statusOf(String key) {
    final isCorrect = question.correctKeys.contains(key);
    final isSelected = selectedKeys.contains(key);

    if (isSelected && isCorrect) return AnswerOptionStatus.correctSelected;
    if (isSelected && !isCorrect) return AnswerOptionStatus.wrongSelected;
    if (!isSelected && isCorrect) return AnswerOptionStatus.correctMissed;
    return AnswerOptionStatus.neutral;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question.question, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 12),
            for (final answer in question.answers) ...[
              AnswerOptionTile(
                text: answer.answer,
                isMultiple: question.isMultiple,
                status: _statusOf(answer.key),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}