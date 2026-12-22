import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/cubit/answers_cubit.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/cubit/answers_events.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/cubit/answers_state.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/widgets/answer_question_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AnswersView extends StatelessWidget {
  final String attemptId;

  const AnswersView({super.key, required this.attemptId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<AnswersCubit>()..doEvent(LoadAnswersEvent(attemptId)),
      child: _AnswersBody(attemptId: attemptId),
    );
  }
}

class _AnswersBody extends StatelessWidget {
  final String attemptId;

  const _AnswersBody({required this.attemptId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.answers),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<AnswersCubit, AnswersState>(
          builder: (context, state) {
            final attemptState = state.attemptState;

            if (attemptState.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final attempt = attemptState.data;
            if (attempt == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(attemptState.errMsg ?? AppStrings.somethingWentWrong),
                    TextButton(
                      onPressed: () => context.read<AnswersCubit>().doEvent(
                        LoadAnswersEvent(attemptId),
                      ),
                      child: const Text(AppStrings.retry),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: attempt.questions.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final question = attempt.questions[i];
                return AnswerQuestionCard(
                  question: question,
                  selectedKeys:
                      attempt.selectedAnswers[question.id] ?? const [],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
