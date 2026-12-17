import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/update_profile_request_model.dart';

abstract interface class ProfileRemoteDataSource {
  Future<BaseResponse<ProfileResponseModel>> getProfile();

  Future<BaseResponse<ProfileResponseModel>> updateProfile(
      UpdateProfileRequestModel request,
      );

  Future<BaseResponse<AuthResponseModel>> changePassword(
      ChangePasswordRequestModel request,
      );
}
