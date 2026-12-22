import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';

abstract interface class ResultsRepo {
  Future<BaseResponse<void>> saveAttempt(ExamAttemptEntity attempt);

  Future<BaseResponse<List<ExamAttemptEntity>>> getAttempts();

  Future<BaseResponse<ExamAttemptEntity?>> getAttemptByExamId(String examId);

  Stream<void> watchAttempts();
}
