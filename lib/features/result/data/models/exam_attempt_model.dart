import 'attempt_question_model.dart';

class ExamAttemptModel {
  final String id;
  final String examId;
  final String examTitle;
  final String subjectName;
  final int durationMinutes;
  final int timeTakenMinutes;
  final int correctCount;
  final int wrongCount;
  final DateTime finishedAt;
  final List<AttemptQuestionModel> questions;

  const ExamAttemptModel({
    required this.id,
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

  int get total => correctCount + wrongCount;
}