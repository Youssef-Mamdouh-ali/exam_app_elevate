import 'package:json_annotation/json_annotation.dart';

part 'metadata_model.g.dart';

@JsonSerializable(createToJson: false)
class MetadataModel {
  final int currentPage;
  final int numberOfPages;
  final int limit;

  MetadataModel({
    required this.currentPage,
    required this.numberOfPages,
    required this.limit,
  });

  factory MetadataModel.fromJson(Map<String, dynamic> json) =>
      _$MetadataModelFromJson(json);
}
