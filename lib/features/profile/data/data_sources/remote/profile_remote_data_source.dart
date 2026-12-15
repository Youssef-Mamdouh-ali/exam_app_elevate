import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/update_profile_request_model.dart';

abstract interface class ProfileRemoteDataSource {
  Future<BaseResponse<ProfileResponseModel>> getProfile();

  Future<BaseResponse<ProfileResponseModel>> updateProfile(
      UpdateProfileRequestModel request,
      );
}
