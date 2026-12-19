import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exam_model.g.dart';

@JsonSerializable()
class ExamModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? title;
  final int? duration;
  final int? numberOfQuestions;

  ExamEntity toEntity() {
    return ExamEntity(
      id: id ?? '',
      title: title ?? '',
      duration: duration ?? 0,
      subjectId: '',
      numberOfQuestions: numberOfQuestions ?? 0,
    );
  }

  ExamModel({this.id, this.title, this.duration, this.numberOfQuestions});

  factory ExamModel.fromJson(Map<String, dynamic> json) =>
      _$ExamModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExamModelToJson(this);
}
