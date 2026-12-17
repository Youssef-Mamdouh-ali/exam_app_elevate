import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_response/safe_api_call.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/api/profile_api_client.dart';
import 'package:exam_app_elevate/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/update_profile_request_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ProfileApiClient _apiClient;

  ProfileRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<ProfileResponseModel>> getProfile() {
    return safeApiCall<ProfileResponseModel>(() => _apiClient.getProfile());
  }

  @override
  Future<BaseResponse<ProfileResponseModel>> updateProfile(
      UpdateProfileRequestModel request,
      ) {
    return safeApiCall<ProfileResponseModel>(
          () => _apiClient.updateProfile(request),
    );
  }

  @override
  Future<BaseResponse<AuthResponseModel>> changePassword(
      ChangePasswordRequestModel request,
      ) {
    return safeApiCall<AuthResponseModel>(
          () => _apiClient.changePassword(request),
    );
  }
}