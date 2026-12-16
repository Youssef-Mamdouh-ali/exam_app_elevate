import 'package:dio/dio.dart';
import 'package:exam_app_elevate/features/auth/data/api/auth_api_client.dart';
import 'package:exam_app_elevate/features/profile/data/api/profile_api_client.dart';
import 'package:injectable/injectable.dart';

@module
abstract class ApiModule {
  @singleton
  AuthApiClient authApiClient(Dio dio) => AuthApiClient(dio);

  @singleton
  ProfileApiClient profileApiClient(Dio dio) => ProfileApiClient(dio);
}
