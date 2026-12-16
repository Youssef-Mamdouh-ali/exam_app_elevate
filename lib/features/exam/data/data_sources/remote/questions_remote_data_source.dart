import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_request_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/question_model.dart';

abstract interface class QuestionsRemoteDataSource {
  Future<BaseResponse<List<QuestionModel>>> getQuestions(String examId);
  Future<BaseResponse<CheckQuestionsResponseModel>> checkQuestions(
      CheckQuestionsRequestModel body,
      );

}