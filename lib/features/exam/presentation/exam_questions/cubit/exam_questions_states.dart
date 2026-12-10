import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';

class ExamQuestionsStates extends Equatable {
  final BaseState<List<QuestionEntity>> questionsState;
  final Map<String, Set<int>> selectedAnswers;
  final int remainingSeconds;
  final ExamResult? result;
  final int currentIndex;
  final bool isTimeOut;

  const ExamQuestionsStates({
    this.questionsState = const BaseState<List<QuestionEntity>>(isLoading: true),
    this.selectedAnswers = const {},
    this.remainingSeconds = 0,
    this.result,
    this.currentIndex = 0,
    this.isTimeOut = false,
  });

  int get total => questionsState.data?.length ?? 0;
  bool get isFirst => currentIndex == 0;
  bool get isLast => total > 0 && currentIndex == total - 1;


  ExamQuestionsStates copyWith({
    BaseState<List<QuestionEntity>>? questionsState,
    Map<String, Set<int>>? selectedAnswers,
    int? remainingSeconds,
    ExamResult? result,
    int? currentIndex,
    bool? isTimeOut,
    bool clearResult = false,
  }) =>
      ExamQuestionsStates(
        questionsState: questionsState ?? this.questionsState,
        selectedAnswers: selectedAnswers ?? this.selectedAnswers,
        remainingSeconds: remainingSeconds ?? this.remainingSeconds,
        result: clearResult ? null : result ?? this.result,
        currentIndex: currentIndex ?? this.currentIndex,
        isTimeOut: isTimeOut ?? this.isTimeOut,
      );
  @override
  List<Object?> get props => [
    questionsState,
    selectedAnswers,
    remainingSeconds,
    result,
    currentIndex,
    isTimeOut,
  ];
}