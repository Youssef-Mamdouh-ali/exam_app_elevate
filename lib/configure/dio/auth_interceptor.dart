import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/Api_headers.dart';

import 'token_provider.dart';

class AuthInterceptor extends Interceptor {
  final TokenProvider _tokenProvider;

  AuthInterceptor(this._tokenProvider);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenProvider.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers[ApiHeaders.token] = token;
    }
    handler.next(options);
  }
}
