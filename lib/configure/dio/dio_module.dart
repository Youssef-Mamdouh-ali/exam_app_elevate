import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:injectable/injectable.dart';

import 'auth_interceptor.dart';
import 'token_provider.dart';

@module
abstract class DioModule {
  @singleton
  Dio dio(TokenProvider tokenProvider) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    dio.interceptors.add(AuthInterceptor(tokenProvider));
    return dio;
  }
}