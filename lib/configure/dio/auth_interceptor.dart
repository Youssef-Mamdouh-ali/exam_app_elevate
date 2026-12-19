import 'package:dio/dio.dart';
import 'package:exam_app_elevate/configure/auth_session/auth_session.dart';
import 'package:exam_app_elevate/core/constants/api_headers.dart';

class AuthInterceptor extends Interceptor {
  final AuthSession _authSession;

  AuthInterceptor(this._authSession);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _authSession.token;
    if (token != null && token.isNotEmpty) {
      options.headers[ApiHeaders.token] = token;
    }
    handler.next(options);
  }
}
