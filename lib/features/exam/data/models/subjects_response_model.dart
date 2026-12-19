import 'package:json_annotation/json_annotation.dart';

import 'metadata_model.dart';
import 'subject_model.dart';

part 'subjects_response_model.g.dart';

@JsonSerializable(createToJson: false)
class SubjectsResponseModel {
  final String message;

  final MetadataModel metadata;

  final List<SubjectModel> subjects;

  SubjectsResponseModel({
    required this.message,
    required this.metadata,
    required this.subjects,
  });

  factory SubjectsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectsResponseModelFromJson(json);
}
