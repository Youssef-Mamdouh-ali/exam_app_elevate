import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/change_password_params.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/update_profile_params.dart';

abstract interface class ProfileRepo {
  Future<BaseResponse<void>> changePassword(ChangePasswordParams params);

  Future<BaseResponse<UserEntity>> getProfile();

  Future<BaseResponse<UserEntity>> updateProfile(UpdateProfileParams params);
}
