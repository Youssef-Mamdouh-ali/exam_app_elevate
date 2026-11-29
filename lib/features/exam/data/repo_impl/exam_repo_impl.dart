import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exams_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/subjects_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/exam_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../configure/base_response/base_response.dart';
import '../../domain/entities/subject_entity.dart';

@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final SubjectsRemoteDataSource _subjectsDataSource;
  final ExamsRemoteDataSource _examsRemoteDataSource;

  ExamRepoImpl(this._subjectsDataSource, this._examsRemoteDataSource);

  @override
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects() async {
    final result = await _subjectsDataSource.getAllSubjects();
    switch (result) {
      case SuccessBaseResponse():
        return SuccessBaseResponse(
          result.data.subjects.map((s) => s.toEntity()).toList(),
        );
      case ErrorBaseResponse():
        return ErrorBaseResponse(result.message);
    }
  }

  @override
  Future<BaseResponse<List<ExamEntity>>> getExamsBySubject(
    String subjectId,
  ) async {
    final result = await _examsRemoteDataSource.getExamsBySubject(subjectId);
    switch (result) {
      case SuccessBaseResponse():
        return SuccessBaseResponse(
          result.data.exams.map((e) => e.toEntity()).toList(),
        );
      case ErrorBaseResponse():
        return ErrorBaseResponse(result.message);
    }
  }
}
