import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/data/data_sources/local/results_local_data_source.dart';
import 'package:exam_app_elevate/features/result/data/mappers/attempt_mapper.dart';
import 'package:exam_app_elevate/features/result/data/models/exam_attempt_model.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/repo/results_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsRepo)
class ResultsRepoImpl implements ResultsRepo {
  final ResultsLocalDataSource _localDataSource;

  ResultsRepoImpl(this._localDataSource);

  @override
  Future<BaseResponse<void>> saveAttempt(ExamAttemptEntity attempt) {
    return _localDataSource.saveAttempt(attempt.toModel());
  }

  @override
  Future<BaseResponse<List<ExamAttemptEntity>>> getAttempts() async {
    final response = await _localDataSource.getAttempts();
    switch (response) {
      case SuccessBaseResponse<List<ExamAttemptModel>>():
        return SuccessBaseResponse<List<ExamAttemptEntity>>(
          response.data.map((e) => e.toEntity()).toList(),
        );
      case ErrorBaseResponse<List<ExamAttemptModel>>():
        return ErrorBaseResponse<List<ExamAttemptEntity>>(response.message);
    }
  }

  @override
  Future<BaseResponse<ExamAttemptEntity?>> getAttemptById(String id) async {
    final response = await _localDataSource.getAttemptById(id);
    switch (response) {
      case SuccessBaseResponse<ExamAttemptModel?>():
        return SuccessBaseResponse<ExamAttemptEntity?>(
          response.data?.toEntity(),
        );
      case ErrorBaseResponse<ExamAttemptModel?>():
        return ErrorBaseResponse<ExamAttemptEntity?>(response.message);
    }
  }

  @override
  Stream<void> watchAttempts() => _localDataSource.watchAttempts();
}
