import 'local_question_model.dart';

class LocalExamModel {
  final String examId;
  final String examTitle;
  final String subjectName;
  final int durationMinutes;
  final int timeTakenMinutes;
  final int correctCount;
  final int wrongCount;
  final DateTime finishedAt;
  final List<LocalQuestionModel> questions;

  const LocalExamModel({
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.durationMinutes,
    required this.timeTakenMinutes,
    required this.correctCount,
    required this.wrongCount,
    required this.finishedAt,
    required this.questions,
  });
}
