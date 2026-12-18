import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exams_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_request_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/answer_submission.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../configure/base_response/base_response.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/subject_entity.dart';
import '../data_sources/remote/questions_remote_data_source.dart';
import '../models/question_model.dart';

@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final ExamsRemoteDataSource _examsRemoteDataSource;
  final QuestionsRemoteDataSource _questionsRemoteDataSource;

  ExamRepoImpl(this._examsRemoteDataSource,this._questionsRemoteDataSource);

  @override
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects() async {
    final result = await _examsRemoteDataSource.getAllSubjects();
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
  @override
  Future<BaseResponse<List<QuestionEntity>>> getQuestions(String examId) async {
    BaseResponse<List<QuestionModel>> response =
    await _questionsRemoteDataSource.getQuestions(examId);

    switch (response) {
      case SuccessBaseResponse<List<QuestionModel>>():
        final List<QuestionEntity> questions = response.data.map((e)=>
            e.toEntity()).toList();
        return SuccessBaseResponse<List<QuestionEntity>>(questions);
      case ErrorBaseResponse<List<QuestionModel>>():
        return ErrorBaseResponse<List<QuestionEntity>>.fromError(response.message);
    }
  }


  @override
  Future<BaseResponse<ExamResult>> checkQuestions(
      List<AnswerSubmissionParams > answers,
      int timeTaken,
      ) async {
    final body = CheckQuestionsRequestModel(
      answers: answers
          .map(
            (a) => AnswerSubmissionModel(
          questionId: a.questionId,
          correct: a.answer,
        ),
      )
          .toList(),
      time: timeTaken,
    );

    final response = await _questionsRemoteDataSource.checkQuestions(body);

    switch (response) {
      case SuccessBaseResponse<CheckQuestionsResponseModel>():
        final data = response.data;
        return SuccessBaseResponse<ExamResult>(data.toEntity());
      case ErrorBaseResponse<CheckQuestionsResponseModel>():
        return ErrorBaseResponse<ExamResult>.fromError( response.message);
    }
  }

}
