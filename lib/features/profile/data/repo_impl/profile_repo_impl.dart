import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/core/constants/app_strings/profile_strings.dart';
import 'package:exam_app_elevate/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/update_profile_request_model.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/change_password_params.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/update_profile_params.dart';
import 'package:exam_app_elevate/features/profile/domain/repo/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDataSource _remoteDataSource;

  final AuthRemoteDataSource _authRemoteDataSource;

  ProfileRepoImpl(this._remoteDataSource, this._authRemoteDataSource);

  @override
  Future<BaseResponse<void>> changePassword(ChangePasswordParams params) async {
    final profile = await getProfile();

    switch (profile) {
      case ErrorBaseResponse<UserEntity>():
        return ErrorBaseResponse<void>(profile.message);
      case SuccessBaseResponse<UserEntity>():
        break;
    }

    final login = await _authRemoteDataSource.login(
      profile.data.email ?? '',
      params.currentPassword,
    );

    switch (login) {
      case ErrorBaseResponse<AuthResponseModel>():
        final isConnectionError =
            login.message == AppStrings.noInternet ||
            login.message == AppStrings.timeout;
        return ErrorBaseResponse<void>(
          isConnectionError
              ? login.message
              : ChangePasswordParams.invalidPassword,
        );
      case SuccessBaseResponse<AuthResponseModel>():
        break;
    }

    final response = await _remoteDataSource.updateProfile(
      UpdateProfileRequestModel(password: params.newPassword),
    );
    switch (response) {
      case SuccessBaseResponse<ProfileResponseModel>():
        return SuccessBaseResponse<void>(null);
      case ErrorBaseResponse<ProfileResponseModel>():
        return ErrorBaseResponse<void>(response.message);
    }
  }

  @override
  Future<BaseResponse<UserEntity>> getProfile() async {
    return _toUser(await _remoteDataSource.getProfile());
  }

  @override
  Future<BaseResponse<UserEntity>> updateProfile(
    UpdateProfileParams params,
  ) async {
    final response = await _remoteDataSource.updateProfile(
      UpdateProfileRequestModel(
        username: params.userName,
        firstName: params.firstName,
        lastName: params.lastName,
        email: params.email,
        phone: params.phone,
      ),
    );
    return _toUser(response);
  }

  BaseResponse<UserEntity> _toUser(
    BaseResponse<ProfileResponseModel> response,
  ) {
    switch (response) {
      case SuccessBaseResponse<ProfileResponseModel>():
        final user = response.data.user;
        if (user == null)
          return ErrorBaseResponse(ProfileStrings.someThingWentWrong);
        return SuccessBaseResponse<UserEntity>(user.toEntity());
      case ErrorBaseResponse<ProfileResponseModel>():
        return ErrorBaseResponse<UserEntity>(response.message);
    }
  }
}
