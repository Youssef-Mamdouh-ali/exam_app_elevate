import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_response/safe_api_call.dart';
import 'package:exam_app_elevate/features/exam/data/api/exam_api_client.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/subjects_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/subjects_response_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SubjectsRemoteDataSource)
class SubjectsRemoteDataSourceImpl implements SubjectsRemoteDataSource {
  final ExamApiClient _apiClient;

  SubjectsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<SubjectsResponseModel>> getAllSubjects() =>
      safeApiCall(() => _apiClient.getAllSubjects());
}
