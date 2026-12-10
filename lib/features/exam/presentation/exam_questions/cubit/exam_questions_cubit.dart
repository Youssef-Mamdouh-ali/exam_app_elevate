import 'dart:async';

import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_questions_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamQuestionsCubit extends Cubit<ExamQuestionsStates> {
  final GetQuestionsUseCase _getQuestionsUseCase;
  Timer? _timer;

  ExamQuestionsCubit(this._getQuestionsUseCase)
      : super(const ExamQuestionsStates());

  void doEvent(ExamQuestionsEvents event) {
    switch (event) {
      case GetExamQuestions():
        _getQuestions(event.examId);

      case SelectAnswer():
        _selectAnswer(event);

      case SubmitExam():
        _submit();

      case NextQuestion():
        _next();

      case PreviousQuestion():
        _previous();

      case QuestionChanged():
        _changeQuestion(event.index);
    }
  }

  void _next() {
    if (state.currentIndex >= state.total - 1) return;
    emit(state.copyWith(currentIndex: state.currentIndex + 1));
  }

  void _previous() {
    if (state.currentIndex <= 0) return;
    emit(state.copyWith(currentIndex: state.currentIndex - 1));
  }

  void _changeQuestion(int index) {
    if (index < 0 || index >= state.total) return;
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> _getQuestions(String examId) async {
    _timer?.cancel();

    emit(state.copyWith(
      questionsState: state.questionsState.copyWith(
        isLoading: true,
        errMsg: null,
      ),
      selectedAnswers: {},
      remainingSeconds: 0,
      currentIndex: 0,
      isTimeOut: false,
      clearResult: true,
    ));

    final response = await _getQuestionsUseCase(examId);

    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        emit(state.copyWith(
          questionsState: state.questionsState.copyWith(
            isLoading: false,
            data: response.data,
          ),
        ));
        final list = response.data ?? [];
        if (list.isNotEmpty) _startTimer(list.first.examDuration);

      case ErrorBaseResponse<List<QuestionEntity>>():
        emit(state.copyWith(
          questionsState: state.questionsState.copyWith(
            isLoading: false,
            errMsg: response.message,
          ),
        ));
    }
  }

  void _startTimer(int minutes) {
    _timer?.cancel();

    if (minutes <= 0 || state.result != null) return;

    emit(state.copyWith(remainingSeconds: minutes * 60));

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (isClosed || state.result != null) {
          timer.cancel();
          return;
        }

        final left = state.remainingSeconds - 1;

        if (left <= 0) {
          timer.cancel();

          emit(state.copyWith(
            remainingSeconds: 0,
            result: _calculateResult(),
            isTimeOut: true,
          ));
        } else {
          emit(state.copyWith(remainingSeconds: left));
        }
      },
    );
  }

  void _selectAnswer(SelectAnswer event) {
    if (state.result != null) return;

    final questions = state.questionsState.data ?? [];

    final questionIndex = questions.indexWhere(
          (q) => q.id == event.questionId,
    );

    if (questionIndex == -1) return;

    final question = questions[questionIndex];

    if (event.index < 0 || event.index >= question.answers.length) return;

    final current = Set<int>.from(
      state.selectedAnswers[event.questionId] ?? {},
    );

    if (event.isMultiple) {
      if (!current.add(event.index)) {
        current.remove(event.index);
      }
    } else {
      current
        ..clear()
        ..add(event.index);
    }

    final updatedAnswers = {
      ...state.selectedAnswers,
      event.questionId: current,
    };

    emit(state.copyWith(selectedAnswers: updatedAnswers));
  }

  ExamResult _calculateResult() {
    final questions = state.questionsState.data ?? [];

    var correct = 0;

    for (final question in questions) {
      final selected = state.selectedAnswers[question.id] ?? {};

      final selectedKeys = selected
          .where((index) => index >= 0 && index < question.answers.length)
          .map((index) => question.answers[index].key)
          .toSet();

      final correctKeys = question.correctKeys.toSet();

      if (selectedKeys.length == correctKeys.length &&
          selectedKeys.containsAll(correctKeys)) {
        correct++;
      }
    }

    return ExamResult(
      correct: correct,
      wrong: questions.length - correct,
      total: questions.length,
    );
  }

  void _submit() {
    if (state.result != null) return;
    _timer?.cancel();
    emit(state.copyWith(result: _calculateResult()));
  }

  int get unansweredCount {
    final questions = state.questionsState.data ?? [];
    return questions
        .where((q) => (state.selectedAnswers[q.id] ?? {}).isEmpty)
        .length;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}