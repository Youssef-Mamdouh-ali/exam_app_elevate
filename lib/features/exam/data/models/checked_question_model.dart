import 'package:json_annotation/json_annotation.dart';

part 'checked_question_model.g.dart';

@JsonSerializable(createToJson: false)
class CheckedQuestionModel {
  @JsonKey(name: 'QID')
  final String? id;

  @JsonKey(name: 'Question')
  final String? question;

  final String? inCorrectAnswer;
  final String? correctAnswer;

  CheckedQuestionModel({
    this.id,
    this.question,
    this.inCorrectAnswer,
    this.correctAnswer,
  });

  factory CheckedQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$CheckedQuestionModelFromJson(json);
}
