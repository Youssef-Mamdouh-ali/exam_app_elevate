import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:exam_app_elevate/features/exam/data/model/question_response_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';


part 'exam_api_client.g.dart';
@RestApi()
abstract class ExamApiClient {

  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(ApiEndpoints.getQuestions)
  Future<QuestionResponse> getQuestions(@Query('exam') String examId);
}