import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';

abstract interface class ExamRepo {
  Future<BaseResponse<List<QuestionEntity>>> getQuestions(String examId);
}