import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';

class ExamQuestionsStates extends Equatable {
  final BaseState<List<QuestionEntity>> questionsState;
  final Map<String, List<String>> selectedAnswers;
  final int remainingSeconds;
  final ExamResult? result;
  final int currentIndex;
  final bool isTimeOut;
  final bool isSubmitting;
  final String? submitErrMsg;
  final String? attemptId;

  const ExamQuestionsStates({
    this.questionsState = const BaseState<List<QuestionEntity>>(
      isLoading: true,
    ),
    this.selectedAnswers = const {},
    this.remainingSeconds = 0,
    this.result,
    this.currentIndex = 0,
    this.isTimeOut = false,
    this.isSubmitting = false,
    this.submitErrMsg,
    this.attemptId,
  });

  int get total => questionsState.data?.length ?? 0;

  bool get isFirst => currentIndex == 0;

  bool get isLast => total > 0 && currentIndex == total - 1;

  QuestionEntity? get currentQuestion {
    final list = questionsState.data;
    if (list == null || currentIndex < 0 || currentIndex >= list.length) {
      return null;
    }
    return list[currentIndex];
  }

  bool get isCurrentAnswered {
    final q = currentQuestion;
    return q != null && (selectedAnswers[q.id]?.isNotEmpty ?? false);
  }

  int get unansweredCount {
    final questions = questionsState.data ?? [];
    return questions
        .where((q) => selectedAnswers[q.id]?.isEmpty ?? true)
        .length;
  }

  ExamQuestionsStates copyWith({
    BaseState<List<QuestionEntity>>? questionsState,
    Map<String, List<String>>? selectedAnswers,
    int? remainingSeconds,
    ExamResult? result,
    int? currentIndex,
    bool? isTimeOut,
    bool? isSubmitting,
    String? submitErrMsg,
    bool clearResult = false,
    bool clearSubmitError = false,
    String? attemptId
  }) => ExamQuestionsStates(
    questionsState: questionsState ?? this.questionsState,
    selectedAnswers: selectedAnswers ?? this.selectedAnswers,
    remainingSeconds: remainingSeconds ?? this.remainingSeconds,
    result: clearResult ? null : result ?? this.result,
    currentIndex: currentIndex ?? this.currentIndex,
    isTimeOut: isTimeOut ?? this.isTimeOut,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    submitErrMsg: clearSubmitError ? null : submitErrMsg ?? this.submitErrMsg,
    attemptId: clearResult ? null : attemptId ?? this.attemptId,
  );

  @override
  List<Object?> get props => [
    questionsState,
    selectedAnswers,
    remainingSeconds,
    result,
    currentIndex,
    isTimeOut,
    isSubmitting,
    submitErrMsg,
    attemptId
  ];
}
