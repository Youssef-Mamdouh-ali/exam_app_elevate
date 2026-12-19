import 'package:exam_app_elevate/features/exam/domain/entities/question_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_type.dart';
import 'package:json_annotation/json_annotation.dart';

import 'answer_model.dart';
import 'exam_model.dart';

part 'question_model.g.dart';

@JsonSerializable(explicitToJson: true)
class QuestionModel {
  @JsonKey(name: '_id')
  final String id;
  final String question;
  final List<AnswerModel> answers;
  final String type;
  final String correct;
  final dynamic subject;
  final ExamModel? exam;
  final DateTime createdAt;

  QuestionModel({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.correct,
    required this.subject,
    required this.exam,
    required this.createdAt,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);

  QuestionEntity toEntity() => QuestionEntity(
    id: id,
    question: question,
    answers: answers.map((e) => e.toEntity()).toList(),
    type: QuestionType.fromApi(type),
    correct: correct,
    examDuration: exam?.duration ?? 30,
  );
}
