import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/data/data_sources/local/results_local_data_source.dart';
import 'package:exam_app_elevate/features/result/data/mappers/local_exam_mapper.dart';
import 'package:exam_app_elevate/features/result/data/models/local_exam_model.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/repo/results_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsRepo)
class ResultsRepoImpl implements ResultsRepo {
  final ResultsLocalDataSource _localDataSource;

  ResultsRepoImpl(this._localDataSource);

  @override
  Future<BaseResponse<void>> saveAttempt(ExamAttemptEntity attempt) {
    return _localDataSource.saveAttempt(attempt.toLocalModel());
  }

  @override
  Future<BaseResponse<List<ExamAttemptEntity>>> getAttempts() async {
    final response = await _localDataSource.getAttempts();
    switch (response) {
      case SuccessBaseResponse<List<LocalExamModel>>():
        return SuccessBaseResponse<List<ExamAttemptEntity>>(
          response.data.map((e) => e.toEntity()).toList(),
        );
      case ErrorBaseResponse<List<LocalExamModel>>():
        return ErrorBaseResponse<List<ExamAttemptEntity>>(response.message);
    }
  }

  @override
  Future<BaseResponse<ExamAttemptEntity?>> getAttemptByExamId(
    String examId,
  ) async {
    final response = await _localDataSource.getAttemptByExamId(examId);
    switch (response) {
      case SuccessBaseResponse<LocalExamModel?>():
        return SuccessBaseResponse<ExamAttemptEntity?>(
          response.data?.toEntity(),
        );
      case ErrorBaseResponse<LocalExamModel?>():
        return ErrorBaseResponse<ExamAttemptEntity?>(response.message);
    }
  }

  @override
  Stream<void> watchAttempts() => _localDataSource.watchAttempts();
}
