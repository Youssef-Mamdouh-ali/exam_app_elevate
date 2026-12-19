import 'package:equatable/equatable.dart';

sealed class ExamQuestionsEvents extends Equatable {}

class GetExamQuestions extends ExamQuestionsEvents {
  final String examId;
  GetExamQuestions(this.examId);

  @override
  List<Object?> get props => [examId];
}

class SubmitExam extends ExamQuestionsEvents {
  SubmitExam();

  @override
  List<Object?> get props => [];
}

class NextQuestion extends ExamQuestionsEvents {
  NextQuestion();

  @override
  List<Object?> get props => [];
}

class PreviousQuestion extends ExamQuestionsEvents {
  PreviousQuestion();

  @override
  List<Object?> get props => [];
}

class QuestionChanged extends ExamQuestionsEvents {
  final int index;
  QuestionChanged(this.index);

  @override
  List<Object?> get props => [index];
}

class SelectAnswer extends ExamQuestionsEvents {
  final String answerKey;
  final bool isMultiple;
  SelectAnswer(this.answerKey, {required this.isMultiple});

  @override
  List<Object?> get props => [answerKey, isMultiple];
}
