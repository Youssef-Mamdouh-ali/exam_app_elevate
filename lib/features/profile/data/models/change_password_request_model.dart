import 'package:json_annotation/json_annotation.dart';

part 'change_password_request_model.g.dart';

@JsonSerializable(createFactory: false)
class ChangePasswordRequestModel {
  final String oldPassword;
  final String password;
  final String rePassword;

  const ChangePasswordRequestModel({
    required this.oldPassword,
    required this.password,
    required this.rePassword,
  });

  Map<String, dynamic> toJson() => _$ChangePasswordRequestModelToJson(this);
}
