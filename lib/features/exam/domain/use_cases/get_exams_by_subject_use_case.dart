import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetExamsBySubjectUseCase {
  final ExamRepo _examRepo;

  GetExamsBySubjectUseCase(this._examRepo);

  Future<BaseResponse<List<ExamEntity>>> call(String subjectId) {
    return _examRepo.getExamsBySubject(subjectId);
  }
}
