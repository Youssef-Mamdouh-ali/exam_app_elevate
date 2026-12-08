import 'package:exam_app_elevate/configure/auth_session/auth_session.dart';
import 'package:exam_app_elevate/core/constants/api_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
@module
abstract class DioModule{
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
          const manualToken = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZiMTQyNzg3MjQ4OGZlNjhjZTlkMmNmZCIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzk2NDgyOTUyfQ.J-a_AuLU4mrL6cCb2-paFXupMZ9G4-3mbYAyfvuoRAo';
          final token = authSession.token ?? manualToken;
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