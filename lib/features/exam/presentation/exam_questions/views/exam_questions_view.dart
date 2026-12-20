import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/router/app_routes.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_questions_args.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/exam_confirm_dialog.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/exam_navigation_bar.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/exam_timer.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/question_progress.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/questions_page_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/show_time_out_dialog.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_score/models/exam_score_args.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ExamQuestionsView extends StatefulWidget {
  final ExamQuestionsArgs args;

  const ExamQuestionsView({super.key, required this.args});

  @override
  State<ExamQuestionsView> createState() => _ExamQuestionsViewState();
}

class _ExamQuestionsViewState extends State<ExamQuestionsView> {
  static const _duration = Duration(milliseconds: 300);
  static const _curve = Curves.easeInOut;

  final _controller = PageController(keepPage: false);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onNext(BuildContext context) {
    final cubit = context.read<ExamQuestionsCubit>();
    cubit.doEvent(cubit.state.isLast ? SubmitExam() : NextQuestion());
  }

  Future<void> _onLeave(BuildContext context) async {
    final leave = await ExamConfirmDialog.show(
      context,
      title: AppStrings.leaveExamTitle,
      message: AppStrings.leaveExamMessage,
      isDestructive: true,
    );

    if (leave == true && context.mounted) {
      Navigator.of(context).pop();
    }
  }

  void _syncPage(int index) {
    if (!_controller.hasClients) return;

    final current = _controller.page?.round() ?? 0;
    if (current == index) return;

    if ((current - index).abs() > 1) {
      _controller.jumpToPage(index);
    } else {
      _controller.animateToPage(index, duration: _duration, curve: _curve);
    }
  }

  Future<void> _showTimeOutDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => ShowTimeOutDialog(),
    );
  }

  Future<void> _onResult(
    BuildContext context,
    ExamQuestionsStates state,
  ) async {
    if (state.isTimeOut) {
      await _showTimeOutDialog(context);
      if (!context.mounted) return;
    }

    final result = state.result;
    if (result == null) return;

    context.pushReplacement(
      AppRoutes.examScore,
      extra: ExamScoreArgs(
        score: result,
        examArgs: widget.args,
        attemptId: state.attemptId ?? '',
      ),
    );
  }

  void _onSubmitError(BuildContext context, ExamQuestionsStates state) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(state.submitErrMsg!),
          action: SnackBarAction(
            label: AppStrings.retry,
            onPressed: () =>
                context.read<ExamQuestionsCubit>().doEvent(SubmitExam()),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ExamQuestionsCubit>()..doEvent(GetExamQuestions(widget.args)),
      child: Builder(
        builder: (context) {
          return MultiBlocListener(
            listeners: [
              BlocListener<ExamQuestionsCubit, ExamQuestionsStates>(
                listenWhen: (p, c) => p.result == null && c.result != null,
                listener: _onResult,
              ),
              BlocListener<ExamQuestionsCubit, ExamQuestionsStates>(
                listenWhen: (p, c) => p.currentIndex != c.currentIndex,
                listener: (context, state) => _syncPage(state.currentIndex),
              ),
              BlocListener<ExamQuestionsCubit, ExamQuestionsStates>(
                listenWhen: (p, c) =>
                    c.submitErrMsg != null && p.submitErrMsg != c.submitErrMsg,
                listener: _onSubmitError,
              ),
            ],
            child: PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, _) {
                if (didPop) return;
                _onLeave(context);
              },
              child: Scaffold(
                appBar: const ExamTimerAppBar(),
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: BlocBuilder<ExamQuestionsCubit, ExamQuestionsStates>(
                      buildWhen: (p, c) => p.questionsState != c.questionsState,
                      builder: (context, state) {
                        final qs = state.questionsState;

                        if (qs.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (qs.errMsg != null && qs.errMsg!.isNotEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(qs.errMsg!, textAlign: TextAlign.center),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: () => context
                                      .read<ExamQuestionsCubit>()
                                      .doEvent(GetExamQuestions(widget.args)),
                                  child: const Text(AppStrings.retry),
                                ),
                              ],
                            ),
                          );
                        }

                        final questions = qs.data ?? [];

                        if (questions.isEmpty) {
                          return const Center(
                            child: Text(AppStrings.noQuestions),
                          );
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            BlocSelector<
                              ExamQuestionsCubit,
                              ExamQuestionsStates,
                              int
                            >(
                              selector: (s) => s.currentIndex,
                              builder: (_, index) => QuestionProgress(
                                current: index + 1,
                                total: questions.length,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Expanded(
                              child: QuestionsPageView(
                                controller: _controller,
                                questions: questions,
                                onPageChanged: (i) => context
                                    .read<ExamQuestionsCubit>()
                                    .doEvent(QuestionChanged(i)),
                              ),
                            ),
                            BlocBuilder<
                              ExamQuestionsCubit,
                              ExamQuestionsStates
                            >(
                              buildWhen: (p, c) =>
                                  p.currentIndex != c.currentIndex ||
                                  p.isCurrentAnswered != c.isCurrentAnswered ||
                                  p.isSubmitting != c.isSubmitting,
                              builder: (context, s) {
                                final canGoNext =
                                    s.isCurrentAnswered && !s.isSubmitting;

                                return ExamNavigationBar(
                                  onBack: s.isFirst || s.isSubmitting
                                      ? null
                                      : () => context
                                            .read<ExamQuestionsCubit>()
                                            .doEvent(PreviousQuestion()),
                                  onNext: canGoNext
                                      ? () => _onNext(context)
                                      : null,
                                  nextLabel: s.isLast
                                      ? AppStrings.submit
                                      : AppStrings.next,
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
