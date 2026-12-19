import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/exams_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/questions_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/data_sources/remote/subjects_remote_data_source.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_request_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/check_questions_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/exams_response_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/question_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subject_model.dart';
import 'package:exam_app_elevate/features/exam/data/models/subjects_response_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/answer_submission.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRepo)
class ExamRepoImpl implements ExamRepo {
  final SubjectsRemoteDataSource _subjectsDataSource;
  final ExamsRemoteDataSource _examsDataSource;
  final QuestionsRemoteDataSource _questionsDataSource;

  ExamRepoImpl(
    this._subjectsDataSource,
    this._examsDataSource,
    this._questionsDataSource,
  );

  @override
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects() async {
    final result = await _subjectsDataSource.getAllSubjects();
    switch (result) {
      case SuccessBaseResponse<SubjectsResponseModel>():
        return SuccessBaseResponse<List<SubjectEntity>>(
          result.data.subjects.map((s) => s.toEntity()).toList(),
        );
      case ErrorBaseResponse<SubjectsResponseModel>():
        return ErrorBaseResponse<List<SubjectEntity>>(result.message);
    }
  }

  @override
  Future<BaseResponse<List<ExamEntity>>> getExamsBySubject(
    String subjectId,
  ) async {
    final result = await _examsDataSource.getExamsBySubject(subjectId);
    switch (result) {
      case SuccessBaseResponse<ExamsResponseModel>():
        return SuccessBaseResponse<List<ExamEntity>>(
          result.data.exams.map((e) => e.toEntity()).toList(),
        );
      case ErrorBaseResponse<ExamsResponseModel>():
        return ErrorBaseResponse<List<ExamEntity>>(result.message);
    }
  }

  @override
  Future<BaseResponse<List<QuestionEntity>>> getQuestions(String examId) async {
    final response = await _questionsDataSource.getQuestions(examId);
    switch (response) {
      case SuccessBaseResponse<List<QuestionModel>>():
        return SuccessBaseResponse<List<QuestionEntity>>(
          response.data.map((q) => q.toEntity()).toList(),
        );
      case ErrorBaseResponse<List<QuestionModel>>():
        return ErrorBaseResponse<List<QuestionEntity>>(response.message);
    }
  }

  @override
  Future<BaseResponse<ExamResult>> checkQuestions(
    List<AnswerSubmissionParams> answers,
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

    final response = await _questionsDataSource.checkQuestions(body);
    switch (response) {
      case SuccessBaseResponse<CheckQuestionsResponseModel>():
        return SuccessBaseResponse<ExamResult>(response.data.toEntity());
      case ErrorBaseResponse<CheckQuestionsResponseModel>():
        return ErrorBaseResponse<ExamResult>(response.message);
    }
  }
}
