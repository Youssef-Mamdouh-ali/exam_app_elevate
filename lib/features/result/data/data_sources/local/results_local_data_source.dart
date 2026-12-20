import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/data/models/exam_attempt_model.dart';

abstract interface class ResultsLocalDataSource {
  Future<BaseResponse<void>> saveAttempt(ExamAttemptModel attempt);

  Future<BaseResponse<List<ExamAttemptModel>>> getAttempts();

  Future<BaseResponse<ExamAttemptModel?>> getAttemptById(String id);

  Stream<void> watchAttempts();
}
