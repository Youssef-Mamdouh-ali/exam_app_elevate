import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exam_model.g.dart';

@JsonSerializable(createToJson: false)
class ExamModel {
  @JsonKey(name: '_id')
  final String id;

  final String title;

  final int duration;

  final String subject;

  final int numberOfQuestions;

  final bool active;

  final DateTime createdAt;

  ExamModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.subject,
    required this.numberOfQuestions,
    required this.active,
    required this.createdAt,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) =>
      _$ExamModelFromJson(json);
}

extension ExamModelMapper on ExamModel {
  ExamEntity toEntity() => ExamEntity(
    id: id,
    title: title,
    duration: duration,
    subjectId: subject,
    numberOfQuestions: numberOfQuestions,
  );
}