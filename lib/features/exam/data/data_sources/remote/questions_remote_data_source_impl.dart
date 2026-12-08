
import 'dart:developer';

import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_response/safe_api_call.dart';
import 'package:exam_app_elevate/features/exam/data/api/exam_api_client.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/questions_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/model/question_model.dart';

import 'package:injectable/injectable.dart';
@Injectable(as: QuestionsRemoteDataSource)
class QuestionsRemoteDataSourceImpl implements QuestionsRemoteDataSource{
  final ExamApiClient _apiClient;
  QuestionsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<List<QuestionModel>>> getQuestions(String examId) {
    return safeApiCall<List<QuestionModel>>(() async {
      final response = await _apiClient.getQuestions(examId);

      log('message: ${response.message}');
      log('count: ${response.questions?.length}');
      log('first: ${response.questions?.firstOrNull?.question}');
      return response.questions ?? [];
    });

  }

}