import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/subjects_response_model.dart';

abstract interface class SubjectsRemoteDataSource {
  Future<BaseResponse<SubjectsResponseModel>> getAllSubjects();
}
