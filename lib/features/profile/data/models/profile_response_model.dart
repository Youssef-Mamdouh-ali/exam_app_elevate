import 'package:exam_app_elevate/features/auth/data/models/user_response_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_response_model.g.dart';

@JsonSerializable(createToJson: false)
class ProfileResponseModel {
  final String? message;
  final UserModel? user;

  ProfileResponseModel({this.message, this.user});

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseModelFromJson(json);
}
