import 'package:exam_app_elevate/configure/auth_session/auth_session.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';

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

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = authSession.token;
          if (token != null) {
            options.headers['token'] = token;
          }
          handler.next(options);
        },
      ),
    );

    return dio;
  }
}
