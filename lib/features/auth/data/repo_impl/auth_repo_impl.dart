import 'package:exam_app_elevate/configure/auth_session/auth_session.dart';
import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:exam_app_elevate/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:exam_app_elevate/features/auth/data/data_sources/remote/forget_password_remote_data_source.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/auth/data/models/register_request_model.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/auth_entity.dart';
import 'package:exam_app_elevate/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  final AuthRemoteDataSource authRemoteDataSource;
  final AuthLocalDataSource authLocalDataSource;
  final AuthSession authSession;
  final ForgotPasswordRemoteDataSource _forgotPasswordRemoteDataSource;

  AuthRepoImpl(
    this.authRemoteDataSource,
    this.authLocalDataSource,
    this.authSession,
    this._forgotPasswordRemoteDataSource,
  );

  @override
  Future<BaseResponse<void>> forgotPassword(String email) {
    return _forgotPasswordRemoteDataSource.forgotPassword(email);
  }

  @override
  Future<BaseResponse<AuthEntity>> login(
    String email,
    String password,
    bool rememberMe,
  ) async {
    BaseResponse<AuthResponseModel> response = await authRemoteDataSource.login(
      email,
      password,
    );
    switch (response) {
      case SuccessBaseResponse<AuthResponseModel>():
        final AuthEntity user = response.data.toEntity();
        if (rememberMe) {
          final saveTokenResponse = await authLocalDataSource.saveToken(
            user.token!,
          );

          switch (saveTokenResponse) {
            case SuccessBaseResponse<void>():
              break;

            case ErrorBaseResponse<void>():
              return ErrorBaseResponse.fromError(saveTokenResponse.message);
          }
        } else {
          await authLocalDataSource.removeToken();
        }
        authSession.setToken(user.token!);
        return SuccessBaseResponse<AuthEntity>(user);
      case ErrorBaseResponse<AuthResponseModel>():
        return ErrorBaseResponse.fromError(response.message);
    }
  }

  @override
  Future<BaseResponse<String?>> getToken() async {
    final response = await authLocalDataSource.getToken();
    switch (response) {
      case SuccessBaseResponse<String?>():
        final token = response.data;
        if (token != null && token.isNotEmpty) {
          authSession.setToken(token);
        }
      case ErrorBaseResponse<String?>():
        return ErrorBaseResponse.fromError(response.message);
    }
    return response;
  }

  @override
  Future<BaseResponse<void>> removeToken() {
    authSession.clear();
    return authLocalDataSource.removeToken();
  }

  @override
  Future<BaseResponse<void>> verifyResetCode(String code) {
    return _forgotPasswordRemoteDataSource.verifyResetCode(code);
  }

  @override
  Future<BaseResponse<void>> resetPassword(String email, String newPassword) {
    return _forgotPasswordRemoteDataSource.resetPassword(email, newPassword);
  }

  @override
  Future<BaseResponse<AuthEntity>> signUp(RegisterRequestModel model) async {
    BaseResponse<AuthResponseModel> response = await authRemoteDataSource
        .signUp(model);

    switch (response) {
      case SuccessBaseResponse<AuthResponseModel>():
        final AuthEntity auth = response.data.toEntity();

        return SuccessBaseResponse<AuthEntity>(auth);
      case ErrorBaseResponse<AuthResponseModel>():
        return ErrorBaseResponse<AuthEntity>(response.message);
    }
  }
}
