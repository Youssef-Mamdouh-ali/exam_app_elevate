import 'package:exam_app_elevate/configure/auth_session/auth_session.dart';
import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/core/constants/app_strings/profile_strings.dart';
import 'package:exam_app_elevate/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:exam_app_elevate/features/profile/data/models/change_password_request_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/profile_response_model.dart';
import 'package:exam_app_elevate/features/profile/data/models/update_profile_request_model.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/change_password_params.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/update_profile_params.dart';
import 'package:exam_app_elevate/features/profile/domain/repo/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _authLocalDataSource;
  final AuthSession _authSession;

  ProfileRepoImpl(
    this._remoteDataSource,
    this._authLocalDataSource,
    this._authSession,
  );

  @override
  Future<BaseResponse<void>> changePassword(ChangePasswordParams params) async {
    final response = await _remoteDataSource.changePassword(
      ChangePasswordRequestModel(
        oldPassword: params.currentPassword,
        password: params.newPassword,
        rePassword: params.rePassword,
      ),
    );

    switch (response) {
      case SuccessBaseResponse<AuthResponseModel>():
        final token = response.data.token;
        if (token != null && token.isNotEmpty) {
          await _replaceToken(token);
        }
        return SuccessBaseResponse<void>(null);
      case ErrorBaseResponse<AuthResponseModel>():
        return ErrorBaseResponse<void>(response.message);
    }
  }

  Future<void> _replaceToken(String token) async {
    _authSession.setToken(token);

    final stored = await _authLocalDataSource.getToken();
    if (stored case SuccessBaseResponse<String?>(data: final String _)) {
      final saved = await _authLocalDataSource.saveToken(token);
      if (saved is ErrorBaseResponse<void>) {
        await _authLocalDataSource.removeToken();
      }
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
        if (user == null) {
          return ErrorBaseResponse<UserEntity>(
            ProfileStrings.someThingWentWrong,
          );
        }
        return SuccessBaseResponse<UserEntity>(user.toEntity());
      case ErrorBaseResponse<ProfileResponseModel>():
        return ErrorBaseResponse<UserEntity>(response.message);
    }
  }
}
