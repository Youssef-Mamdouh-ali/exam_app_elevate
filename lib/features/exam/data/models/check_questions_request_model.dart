import 'package:json_annotation/json_annotation.dart';

part 'check_questions_request_model.g.dart';

@JsonSerializable(createFactory: false, explicitToJson: true)
class CheckQuestionsRequestModel {
  final List<AnswerSubmissionModel> answers;
  final int time;

  CheckQuestionsRequestModel({required this.answers, required this.time});

  Map<String, dynamic> toJson() => _$CheckQuestionsRequestModelToJson(this);
}

@JsonSerializable(createFactory: false)
class AnswerSubmissionModel {
  final String questionId;
  final String correct;

  AnswerSubmissionModel({required this.questionId, required this.correct});

  Map<String, dynamic> toJson() => _$AnswerSubmissionModelToJson(this);
}
