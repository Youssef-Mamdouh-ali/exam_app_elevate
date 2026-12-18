import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/options_list.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/question_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionPage extends StatelessWidget {
  const QuestionPage({super.key, required this.question});

  final QuestionEntity question;

  @override
  Widget build(BuildContext context) {
    final selectedKeys = context.select<ExamQuestionsCubit, List<String>>(
          (cubit) => cubit.state.selectedAnswers[question.id] ?? const [],
    );

    return ListView(
      children: [
        QuestionText(text: question.question),
        const SizedBox(height: 20),
        OptionsList(
          isMultiple: question.isMultiple,
          answers: question.answers,
          selectedKeys: selectedKeys,
          onSelect: (key) => context.read<ExamQuestionsCubit>().doEvent(
            SelectAnswer(key, isMultiple: question.isMultiple),
          ),
        ),
      ],
    );
  }
}