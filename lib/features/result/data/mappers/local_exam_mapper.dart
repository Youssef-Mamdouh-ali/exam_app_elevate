import 'package:exam_app_elevate/features/exam/domain/entities/answer_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_type.dart';
import 'package:exam_app_elevate/features/result/data/models/local_answer_model.dart';
import 'package:exam_app_elevate/features/result/data/models/local_exam_model.dart';
import 'package:exam_app_elevate/features/result/data/models/local_question_model.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';

extension LocalAnswerModelMapper on LocalAnswerModel {
  AnswerEntity toEntity() => AnswerEntity(answer: answer, key: key);
}

extension AnswerEntityLocalMapper on AnswerEntity {
  LocalAnswerModel toLocalModel() => LocalAnswerModel(key: key, answer: answer);
}

extension LocalQuestionModelMapper on LocalQuestionModel {
  QuestionEntity toEntity() => QuestionEntity(
    id: id,
    question: question,
    answers: answers.map((e) => e.toEntity()).toList(),
    type: QuestionType.values.asNameMap()[type] ?? QuestionType.multipleChoice,
    examDuration: examDuration,
    correct: correct,
  );
}

extension QuestionEntityLocalMapper on QuestionEntity {
  LocalQuestionModel toLocalModel(List<String> selectedKeys) =>
      LocalQuestionModel(
        id: id,
        question: question,
        answers: answers.map((e) => e.toLocalModel()).toList(),
        type: type.name,
        examDuration: examDuration,
        correct: correct,
        selectedKeys: selectedKeys,
      );
}

extension LocalExamModelMapper on LocalExamModel {
  ExamAttemptEntity toEntity() => ExamAttemptEntity(
    examId: examId,
    examTitle: examTitle,
    subjectName: subjectName,
    durationMinutes: durationMinutes,
    timeTakenMinutes: timeTakenMinutes,
    result: ExamResult(
      correct: correctCount,
      wrong: wrongCount,
      total: correctCount + wrongCount,
    ),
    finishedAt: finishedAt,
    questions: questions.map((q) => q.toEntity()).toList(),
    selectedAnswers: {for (final q in questions) q.id: q.selectedKeys},
  );
}

extension ExamAttemptEntityLocalMapper on ExamAttemptEntity {
  LocalExamModel toLocalModel() => LocalExamModel(
    examId: examId,
    examTitle: examTitle,
    subjectName: subjectName,
    durationMinutes: durationMinutes,
    timeTakenMinutes: timeTakenMinutes,
    correctCount: result.correct,
    wrongCount: result.wrong,
    finishedAt: finishedAt,
    questions: questions
        .map((q) => q.toLocalModel(selectedAnswers[q.id] ?? const []))
        .toList(),
  );
}
