import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_response/safe_api_call.dart';
import 'package:exam_app_elevate/features/exam/data/api/exam_api_client.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exams_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_response_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamsRemoteDataSource)
class ExamsRemoteDataSourceImpl implements ExamsRemoteDataSource {
  final ExamApiClient _apiClient;

  ExamsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<ExamsResponseModel>> getExamsBySubject(String subjectId) {
    return safeApiCall<ExamsResponseModel>(
      () => _apiClient.getExamsBySubject(subjectId),
    );
  }
}
