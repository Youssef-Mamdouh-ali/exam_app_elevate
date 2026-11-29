import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/data/models/auth_response_model.dart';
import 'package:exam_app_elevate/features/auth/data/models/register_request_model.dart';

abstract interface class AuthRemoteDataSource {

  Future<BaseResponse<AuthResponseModel>> signUp(RegisterRequestModel model);

  Future<BaseResponse<AuthResponseModel>> login(String email, String password);
}