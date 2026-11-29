import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'subject_model.g.dart';

@JsonSerializable(createToJson: false)
class SubjectModel {
  @JsonKey(name: '_id')
  final String id;

  final String name;

  final String icon;

  final DateTime createdAt;

  SubjectModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.createdAt,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectModelFromJson(json);
}

extension SubjectModelMapper on SubjectModel {
  SubjectEntity toEntity() => SubjectEntity(
    id: id,
    name: name,
    icon: icon,
  );
}