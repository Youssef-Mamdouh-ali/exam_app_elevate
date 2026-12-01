import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllSubjectsUseCase {
  final ExamRepo _examRepo;

  GetAllSubjectsUseCase(this._examRepo);

  Future<BaseResponse<List<SubjectEntity>>> call() {
    return _examRepo.getAllSubjects();
  }
}
