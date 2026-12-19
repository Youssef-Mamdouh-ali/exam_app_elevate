import 'package:dio/dio.dart';
import 'package:exam_app_elevate/configure/auth_session/auth_session.dart';
import 'package:exam_app_elevate/configure/dio/auth_interceptor.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioModule {
  @singleton
  Dio dio(AuthSession authSession) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.add(AuthInterceptor(authSession));

    return dio;
  }
}
