import 'package:exam_app_elevate/features/exam/domain/entities/answer_submission.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/repo/exam_repo.dart';
import 'package:injectable/injectable.dart';

import '../../../../configure/base_response/base_response.dart';

@injectable
class SubmitExamUseCase {
  static const _emptyAnswer = 'empty';

  final ExamRepo _repo;
  SubmitExamUseCase(this._repo);

  Future<BaseResponse<ExamResult>> call({
    required List<QuestionEntity> questions,
    required Map<String, List<String>> selectedAnswers,
    required int timeTaken,
  }) {
    final answers = questions.map((question) {
      final keys = selectedAnswers[question.id];
      final hasAnswer = keys != null && keys.isNotEmpty;

      return AnswerSubmissionParams (
        questionId: question.id,
        answer: hasAnswer ? keys.join(',') : _emptyAnswer,
      );
    }).toList();

    return _repo.checkQuestions(answers, timeTaken);
  }
}