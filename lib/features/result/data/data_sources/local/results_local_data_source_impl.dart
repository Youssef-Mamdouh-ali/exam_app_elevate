import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_response/safe_api_call.dart';
import 'package:exam_app_elevate/features/result/data/data_sources/local/results_local_data_source.dart';
import 'package:exam_app_elevate/features/result/data/models/local_exam_model.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsLocalDataSource)
class ResultsLocalDataSourceImpl implements ResultsLocalDataSource {
  final Box<LocalExamModel> _box;

  ResultsLocalDataSourceImpl(this._box);

  @override
  Future<BaseResponse<void>> saveAttempt(LocalExamModel attempt) {
    return safeApiCall<void>(() => _box.put(attempt.examId, attempt));
  }

  @override
  Future<BaseResponse<List<LocalExamModel>>> getAttempts() {
    return safeApiCall<List<LocalExamModel>>(() async {
      return _box.values.toList()
        ..sort((a, b) => b.finishedAt.compareTo(a.finishedAt));
    });
  }

  @override
  Future<BaseResponse<LocalExamModel?>> getAttemptByExamId(String examId) {
    return safeApiCall<LocalExamModel?>(() async => _box.get(examId));
  }

  @override
  Stream<void> watchAttempts() => _box.watch();
}