import 'package:exam_app_elevate/configure/di/di.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_cubit.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_states.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/exam_navigation_bar.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/exam_timer.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/question_progress.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/questions_page_view.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/widgets/show_time_out_dialog.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_score/views/exam_score_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExamQuestionsView extends StatefulWidget {
  const ExamQuestionsView({super.key});

  @override
  State<ExamQuestionsView> createState() => _ExamQuestionsViewState();
}

class _ExamQuestionsViewState extends State<ExamQuestionsView> {
  static const _examId = '69d980167c82914570305e19';
  static const _duration = Duration(milliseconds: 300);
  static const _curve = Curves.easeInOut;

  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onNext(BuildContext context, ExamQuestionsStates state) async {
    final cubit = context.read<ExamQuestionsCubit>();
    if (!state.isLast) {
      cubit.doEvent( NextQuestion());
      return;
    }
    final left = cubit.unansweredCount;
    final ok = await _confirm(
      context,
      title: AppStrings.submitExamTitle,
      message: left == 0
          ? AppStrings.submitExamMessage
          : AppStrings.unansweredMessage(left),
    );
    if (ok == true) cubit.doEvent( SubmitExam());
  }

  void _syncPage(int index) {
    if (!_controller.hasClients) return;
    if (_controller.page?.round() == index) return;
    _controller.animateToPage(index, duration: _duration, curve: _curve);
  }

  Future<bool?> _confirm(
      BuildContext context, {
        required String title,
        required String message,
      }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(AppStrings.confirm),
          ),
        ],
      ),
    );
  }


  Future<void> _showTimeOutDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return ShowTimeOutDialog();
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      getIt<ExamQuestionsCubit>()..doEvent( GetExamQuestions(_examId)),
      child: Builder(
        builder: (context) {
          return MultiBlocListener(
            listeners: [
              BlocListener<ExamQuestionsCubit, ExamQuestionsStates>(
                listenWhen: (previous, current) =>
                previous.result == null && current.result != null,
                listener: (context, state) async {
                  if (!context.mounted) return;

                  if (state.isTimeOut) {
                    await _showTimeOutDialog(context);

                    if (!context.mounted) return;
                  }

                  final result = state.result;
                  if (result == null) return;

                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => ExamResultView(result: result),
                    ),
                        (route) => route.isFirst,
                  );
                },
              ),
              BlocListener<ExamQuestionsCubit, ExamQuestionsStates>(
                listenWhen: (p, c) => p.currentIndex != c.currentIndex,
                listener: (context, state) => _syncPage(state.currentIndex),
              ),
            ],
            child: PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, _) async {
                if (didPop) return;
                final leave = await _confirm(
                  context,
                  title: AppStrings.leaveExamTitle,
                  message: AppStrings.leaveExamMessage,
                );
                if (leave == true && context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              child: Scaffold(
                appBar: const ExamTimerAppBar(),
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: BlocBuilder<ExamQuestionsCubit, ExamQuestionsStates>(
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
                                      .doEvent(GetExamQuestions(_examId)),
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
                            QuestionProgress(
                              current: state.currentIndex + 1,
                              total: state.total,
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
                            ExamNavigationBar(
                              onBack: state.isFirst
                                  ? null
                                  : () => context
                                  .read<ExamQuestionsCubit>()
                                  .doEvent(PreviousQuestion()),
                              onNext: () => _onNext(context, state),
                              nextLabel: state.isLast
                                  ? AppStrings.submit
                                  : AppStrings.next,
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