import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings/result_strings.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/answer_submission.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/use_cases/save_attempt_use_case.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubmitExamUseCase {
  static const _emptyAnswer = ResultStrings.emptyAnswer;

  final ExamRepo _repo;
  final SaveAttemptUseCase _saveAttemptUseCase;

  SubmitExamUseCase(this._repo, this._saveAttemptUseCase);

  Future<BaseResponse<ExamResult>> call({
    required ExamEntity exam,
    required String subjectName,
    required List<QuestionEntity> questions,
    required Map<String, List<String>> selectedAnswers,
    required int timeTaken,
  }) async {
    final answers = questions.map((question) {
      final keys = selectedAnswers[question.id];
      final hasAnswer = keys != null && keys.isNotEmpty;

      return AnswerSubmissionParams(
        questionId: question.id,
        answer: hasAnswer ? keys.join(',') : _emptyAnswer,
      );
    }).toList();

    final response = await _repo.checkQuestions(answers, timeTaken);

    if (response case SuccessBaseResponse<ExamResult>(data: final result)) {
      await _saveAttemptUseCase(
        ExamAttemptEntity(
          examId: exam.id,
          examTitle: exam.title,
          subjectName: subjectName,
          durationMinutes: exam.duration,
          timeTakenMinutes: timeTaken,
          result: result,
          finishedAt: DateTime.now(),
          questions: questions,
          selectedAnswers: selectedAnswers,
        ),
      );
    }

    return response;
  }
}
