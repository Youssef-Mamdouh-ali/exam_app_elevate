import 'dart:async';

import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_questions_args.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_questions_use_case.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/submit_exam_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/exam_questions/cubit/exam_questions_states.dart';
import 'package:exam_app_elevate/features/result/domain/entities/attempt_answer_entity.dart';
import 'package:exam_app_elevate/features/result/domain/entities/attempt_question_entity.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/use_cases/save_attempt_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamQuestionsCubit extends Cubit<ExamQuestionsStates> {
  final GetQuestionsUseCase _getQuestionsUseCase;
  final SubmitExamUseCase _submitExamUseCase;
  final SaveAttemptUseCase _saveAttemptUseCase;
  Timer? _timer;
  ExamQuestionsArgs? _args;

  ExamQuestionsCubit(
    this._getQuestionsUseCase,
    this._submitExamUseCase,
    this._saveAttemptUseCase,
  ) : super(const ExamQuestionsStates());

  void doEvent(ExamQuestionsEvents event) {
    switch (event) {
      case GetExamQuestions():
        _getQuestions(event.args);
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
    if (!state.isCurrentAnswered) return;
    emit(state.copyWith(currentIndex: state.currentIndex + 1));
  }

  void _previous() {
    if (state.currentIndex <= 0) return;
    emit(state.copyWith(currentIndex: state.currentIndex - 1));
  }

  void _changeQuestion(int index) {
    if (index < 0 || index >= state.total) return;
    if (index > state.currentIndex && !state.isCurrentAnswered) return;
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> _getQuestions(ExamQuestionsArgs args) async {
    _args = args;
    _timer?.cancel();

    emit(
      state.copyWith(
        questionsState: state.questionsState.copyWith(
          isLoading: true,
          errMsg: null,
        ),
        selectedAnswers: {},
        remainingSeconds: 0,
        currentIndex: 0,
        isTimeOut: false,
        isSubmitting: false,
        clearResult: true,
        clearSubmitError: true,
      ),
    );

    final response = await _getQuestionsUseCase(args.exam.id);

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionsState: state.questionsState.copyWith(
              isLoading: false,
              data: response.data,
            ),
          ),
        );
        final list = response.data;
        if (list.isNotEmpty) _startTimer(list.first.examDuration);

      case ErrorBaseResponse<List<QuestionEntity>>():
        emit(
          state.copyWith(
            questionsState: state.questionsState.copyWith(
              isLoading: false,
              errMsg: response.message,
            ),
          ),
        );
    }
  }

  void _startTimer(int minutes) {
    _timer?.cancel();

    if (minutes <= 0 || state.result != null) return;

    emit(state.copyWith(remainingSeconds: minutes * 60));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed || state.result != null) {
        timer.cancel();
        return;
      }

      final left = state.remainingSeconds - 1;

      if (left <= 0) {
        timer.cancel();
        emit(state.copyWith(remainingSeconds: 0, isTimeOut: true));
        _submit();
      } else {
        emit(state.copyWith(remainingSeconds: left));
      }
    });
  }

  void _selectAnswer(SelectAnswer event) {
    if (state.result != null || state.isSubmitting || state.isTimeOut) return;

    final question = state.currentQuestion;
    if (question == null) return;

    final current = [...?state.selectedAnswers[question.id]];

    if (event.isMultiple) {
      if (current.contains(event.answerKey)) {
        current.remove(event.answerKey);
      } else {
        current.add(event.answerKey);
      }
    } else {
      current
        ..clear()
        ..add(event.answerKey);
    }

    emit(
      state.copyWith(
        selectedAnswers: {...state.selectedAnswers, question.id: current},
      ),
    );
  }

  Future<void> _submit() async {
    if (state.result != null || state.isSubmitting) return;

    emit(state.copyWith(isSubmitting: true, clearSubmitError: true));

    final questions = state.questionsState.data ?? [];
    final totalSeconds = (questions.firstOrNull?.examDuration ?? 0) * 60;
    final timeTaken = ((totalSeconds - state.remainingSeconds) / 60).ceil();

    final response = await _submitExamUseCase(
      questions: questions,
      selectedAnswers: state.selectedAnswers,
      timeTaken: timeTaken,
    );

    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<ExamResult>():
        _timer?.cancel();
        final attempt = _buildAttempt(response.data, questions, timeTaken);
        await _saveAttemptUseCase(attempt);
        if (isClosed) return;
        emit(
          state.copyWith(
            isSubmitting: false,
            result: response.data,
            attemptId: attempt.id,
          ),
        );
      case ErrorBaseResponse<ExamResult>():
        emit(
          state.copyWith(isSubmitting: false, submitErrMsg: response.message),
        );
    }
  }

  ExamAttemptEntity _buildAttempt(
    ExamResult result,
    List<QuestionEntity> questions,
    int timeTaken,
  ) {
    final args = _args!;
    return ExamAttemptEntity(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      examId: args.exam.id,
      examTitle: args.exam.title,
      subjectName: args.subjectName,
      durationMinutes: args.exam.duration,
      timeTakenMinutes: timeTaken,
      correctCount: result.correct,
      wrongCount: result.wrong,
      finishedAt: DateTime.now(),
      questions: questions
          .map(
            (q) => AttemptQuestionEntity(
              id: q.id,
              text: q.question,
              isMultiple: q.isMultiple,
              answers: q.answers
                  .map((a) => AttemptAnswerEntity(key: a.key, text: a.answer))
                  .toList(),
              correctKeys: q.correctKeys,
              selectedKeys: state.selectedAnswers[q.id] ?? const [],
            ),
          )
          .toList(),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
