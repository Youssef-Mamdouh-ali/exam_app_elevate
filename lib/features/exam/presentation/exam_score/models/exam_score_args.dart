import 'package:exam_app_elevate/features/exam/data/models/exam_questions_args.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';

class ExamScoreArgs {
  final ExamResult score;
  final ExamQuestionsArgs examArgs;
  final String attemptId;

  const ExamScoreArgs({
    required this.score,
    required this.examArgs,
    required this.attemptId,
  });
}
