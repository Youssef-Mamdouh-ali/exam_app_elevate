import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';

class ExamScoreArgs {
  final ExamResult score;
  final String examId;

  const ExamScoreArgs({required this.score, required this.examId});
}
