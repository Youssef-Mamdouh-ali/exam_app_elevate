import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/result/domain/entities/attempt_question_entity.dart';

class ExamAttemptEntity extends Equatable {
  final String id;
  final String examId;
  final String examTitle;
  final String subjectName;
  final int durationMinutes;
  final int timeTakenMinutes;
  final int correctCount;
  final int wrongCount;
  final DateTime finishedAt;
  final List<AttemptQuestionEntity> questions;

  const ExamAttemptEntity({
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

  @override
  List<Object?> get props => [
    id,
    examId,
    examTitle,
    subjectName,
    durationMinutes,
    timeTakenMinutes,
    correctCount,
    wrongCount,
    finishedAt,
    questions,
  ];
}
