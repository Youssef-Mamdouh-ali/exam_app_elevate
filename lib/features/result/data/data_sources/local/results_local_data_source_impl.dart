import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_response/safe_api_call.dart';
import 'package:exam_app_elevate/features/result/data/data_sources/local/results_local_data_source.dart';
import 'package:exam_app_elevate/features/result/data/models/exam_attempt_model.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsLocalDataSource)
class ResultsLocalDataSourceImpl implements ResultsLocalDataSource {
  final Box<ExamAttemptModel> _box;

  ResultsLocalDataSourceImpl(this._box);

  @override
  Future<BaseResponse<void>> saveAttempt(ExamAttemptModel attempt) {
    return safeApiCall<void>(() => _box.put(attempt.id, attempt));
  }

  @override
  Future<BaseResponse<List<ExamAttemptModel>>> getAttempts() {
    return safeApiCall<List<ExamAttemptModel>>(() async {
      final list = _box.values.toList()
        ..sort((a, b) => b.finishedAt.compareTo(a.finishedAt));
      return list;
    });
  }

  @override
  Future<BaseResponse<ExamAttemptModel?>> getAttemptById(String id) {
    return safeApiCall<ExamAttemptModel?>(() async => _box.get(id));
  }

  @override
  Stream<void> watchAttempts() => _box.watch();
}
