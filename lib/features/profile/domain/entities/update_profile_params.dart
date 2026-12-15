import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';

class UpdateProfileParams {
  final String? userName;

  final String? firstName;

  final String? lastName;

  final String? email;

  final String? phone;

  const UpdateProfileParams({
    this.userName,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });

  factory UpdateProfileParams.diff(UserEntity original, UserEntity edited) {
    String? changed(String? before, String? after) {
      final value = after?.trim();
      if (value == null || value == (before ?? '')) return null;
      return value;
    }

    return UpdateProfileParams(
      userName: changed(original.username, edited.username),
      firstName: changed(original.firstName, edited.firstName),
      lastName: changed(original.lastName, edited.lastName),
      email: changed(original.email, edited.email),
      phone: changed(original.phone, edited.phone),
    );
  }

  bool get isEmpty =>
      userName == null &&
      firstName == null &&
      lastName == null &&
      email == null &&
      phone == null;
}
