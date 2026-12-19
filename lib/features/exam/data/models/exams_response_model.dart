import 'package:json_annotation/json_annotation.dart';

import 'exam_model.dart';
import 'metadata_model.dart';

part 'exams_response_model.g.dart';

@JsonSerializable(createToJson: false)
class ExamsResponseModel {
  final String message;

  final MetadataModel metadata;

  final List<ExamModel> exams;

  ExamsResponseModel({
    required this.message,
    required this.metadata,
    required this.exams,
  });

  factory ExamsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExamsResponseModelFromJson(json);
}
