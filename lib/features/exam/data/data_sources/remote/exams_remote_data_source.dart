import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subjects_response_model.dart';

abstract interface class ExamsRemoteDataSource {
  Future<BaseResponse<ExamsResponseModel>> getExamsBySubject(String subjectId);

  Future<BaseResponse<SubjectsResponseModel>> getAllSubjects();
}
