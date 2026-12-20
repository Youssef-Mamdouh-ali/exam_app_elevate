import 'package:exam_app_elevate/features/result/data/models/attempt_answer_model.dart';
import 'package:exam_app_elevate/features/result/data/models/attempt_question_model.dart';
import 'package:exam_app_elevate/features/result/data/models/exam_attempt_model.dart';
import 'package:exam_app_elevate/features/result/domain/entities/attempt_answer_entity.dart';
import 'package:exam_app_elevate/features/result/domain/entities/attempt_question_entity.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';

extension AttemptAnswerModelMapper on AttemptAnswerModel {
  AttemptAnswerEntity toEntity() => AttemptAnswerEntity(key: key, text: text);
}

extension AttemptQuestionModelMapper on AttemptQuestionModel {
  AttemptQuestionEntity toEntity() => AttemptQuestionEntity(
    id: id,
    text: text,
    isMultiple: isMultiple,
    answers: answers.map((e) => e.toEntity()).toList(),
    correctKeys: correctKeys,
    selectedKeys: selectedKeys,
  );
}

extension ExamAttemptModelMapper on ExamAttemptModel {
  ExamAttemptEntity toEntity() => ExamAttemptEntity(
    id: id,
    examId: examId,
    examTitle: examTitle,
    subjectName: subjectName,
    durationMinutes: durationMinutes,
    timeTakenMinutes: timeTakenMinutes,
    correctCount: correctCount,
    wrongCount: wrongCount,
    finishedAt: finishedAt,
    questions: questions.map((e) => e.toEntity()).toList(),
  );
}

extension AttemptAnswerEntityMapper on AttemptAnswerEntity {
  AttemptAnswerModel toModel() => AttemptAnswerModel(key: key, text: text);
}

extension AttemptQuestionEntityMapper on AttemptQuestionEntity {
  AttemptQuestionModel toModel() => AttemptQuestionModel(
    id: id,
    text: text,
    isMultiple: isMultiple,
    answers: answers.map((e) => e.toModel()).toList(),
    correctKeys: correctKeys,
    selectedKeys: selectedKeys,
  );
}

extension ExamAttemptEntityMapper on ExamAttemptEntity {
  ExamAttemptModel toModel() => ExamAttemptModel(
    id: id,
    examId: examId,
    examTitle: examTitle,
    subjectName: subjectName,
    durationMinutes: durationMinutes,
    timeTakenMinutes: timeTakenMinutes,
    correctCount: correctCount,
    wrongCount: wrongCount,
    finishedAt: finishedAt,
    questions: questions.map((e) => e.toModel()).toList(),
  );
}
