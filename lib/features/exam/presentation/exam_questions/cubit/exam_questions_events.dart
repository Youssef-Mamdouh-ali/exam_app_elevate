import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_questions_args.dart';

sealed class ExamQuestionsEvents extends Equatable {}

class GetExamQuestions extends ExamQuestionsEvents {
  final ExamQuestionsArgs args;
  GetExamQuestions(this.args);

  @override
  List<Object?> get props => [args];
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
