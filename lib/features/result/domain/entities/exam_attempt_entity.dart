import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';

class ExamAttemptEntity extends Equatable {
  final String examId;
  final String examTitle;
  final String subjectName;
  final int durationMinutes;
  final int timeTakenMinutes;
  final ExamResult result;
  final DateTime finishedAt;
  final List<QuestionEntity> questions;
  final Map<String, List<String>> selectedAnswers;

  const ExamAttemptEntity({
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    required this.durationMinutes,
    required this.timeTakenMinutes,
    required this.result,
    required this.finishedAt,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  List<Object?> get props => [
    examId,
    examTitle,
    subjectName,
    durationMinutes,
    timeTakenMinutes,
    result,
    finishedAt,
    questions,
    selectedAnswers,
  ];
}
