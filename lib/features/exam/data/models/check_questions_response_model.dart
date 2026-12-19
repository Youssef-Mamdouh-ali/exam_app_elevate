import 'package:exam_app_elevate/features/exam/data/models/checked_question_model.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_questions_response_model.g.dart';

@JsonSerializable(createToJson: false)
class CheckQuestionsResponseModel {
  final String? message;
  final int? correct;
  final int? wrong;

  @JsonKey(name: 'WrongQuestions')
  final List<CheckedQuestionModel>? wrongQuestions;

  @JsonKey(name: 'correctQuestions')
  final List<CheckedQuestionModel>? correctQuestions;

  CheckQuestionsResponseModel({
    this.message,
    this.correct,
    this.wrong,
    this.wrongQuestions,
    this.correctQuestions,
  });

  factory CheckQuestionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CheckQuestionsResponseModelFromJson(json);

  ExamResult toEntity() {
    final c = correct ?? 0;
    final w = wrong ?? 0;
    return ExamResult(correct: c, wrong: w, total: c + w);
  }
}
