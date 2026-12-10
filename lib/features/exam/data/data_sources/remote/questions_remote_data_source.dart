import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/model/question_model.dart';

abstract interface class QuestionsRemoteDataSource {
  Future<BaseResponse<List<QuestionModel>>> getQuestions(String examId);

}