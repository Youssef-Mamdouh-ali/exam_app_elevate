import 'package:json_annotation/json_annotation.dart';

part 'update_profile_request_model.g.dart';

@JsonSerializable(createFactory: false, includeIfNull: false)
class UpdateProfileRequestModel {
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  UpdateProfileRequestModel({
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });

  Map<String, dynamic> toJson() => _$UpdateProfileRequestModelToJson(this);
}
