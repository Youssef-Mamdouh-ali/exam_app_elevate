import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:exam_app_elevate/core/constants/api_params.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_request_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subjects_response_model.dart';
import 'package:retrofit/retrofit.dart';

import '../models/question_response_model.dart';



part 'exam_api_client.g.dart';
@RestApi()
abstract class ExamApiClient {
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(ApiEndpoints.getAllSubjects)
  Future<SubjectsResponseModel> getAllSubjects();

  @GET(ApiEndpoints.getAllExams)
  Future<ExamsResponseModel> getExamsBySubject(
      @Query(ApiParams.subject) String subjectId,
      );

  @GET(ApiEndpoints.getQuestions)
  Future<QuestionResponse> getQuestions(@Query('exam') String examId);

  @POST(ApiEndpoints.checkQuestions)
  Future<CheckQuestionsResponseModel> checkQuestions(
      @Body() CheckQuestionsRequestModel body,
      );
}
