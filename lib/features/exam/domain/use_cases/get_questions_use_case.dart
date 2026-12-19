import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetQuestionsUseCase {
  final ExamRepo _examRepo;
  GetQuestionsUseCase(this._examRepo);
  Future<BaseResponse<List<QuestionEntity>>> call(String examId) async {
    return await _examRepo.getQuestions(examId);
  }
}
