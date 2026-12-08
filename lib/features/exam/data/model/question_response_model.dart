// data/model/question_response_model.dart
import 'package:json_annotation/json_annotation.dart';

import 'question_model.dart';

part 'question_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class QuestionResponse {
  final String message;
  final List<QuestionModel> questions;

  QuestionResponse({
    required this.message,
    required this.questions,
  });

  factory QuestionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionResponseToJson(this);
}