import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/update_profile_request_model.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_api_client.g.dart';

@RestApi()
abstract class ProfileApiClient {
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;

  @GET(ApiEndpoints.profileData)
  Future<ProfileResponseModel> getProfile();

  @PUT(ApiEndpoints.updateProfile)
  Future<ProfileResponseModel> updateProfile(
      @Body() UpdateProfileRequestModel request,
      );

  @PATCH(ApiEndpoints.changePassword)
  Future<AuthResponseModel> changePassword(
      @Body() ChangePasswordRequestModel request,
      );
}