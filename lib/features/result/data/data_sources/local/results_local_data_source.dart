import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/data/models/local_exam_model.dart';

abstract interface class ResultsLocalDataSource {
  Future<BaseResponse<void>> saveAttempt(LocalExamModel attempt);

  Future<BaseResponse<List<LocalExamModel>>> getAttempts();

  Future<BaseResponse<LocalExamModel?>> getAttemptByExamId(String examId);

  Stream<void> watchAttempts();
}
