import 'package:dio/dio.dart';
import 'package:exam_app_elevate/core/constants/Api_headers.dart';

import 'token_provider.dart';

class AuthInterceptor extends Interceptor {
  final TokenProvider _tokenProvider;
  final String? defToken='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZiMTQyNzg3MjQ4OGZlNjhjZTlkMmNmZCIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzk2NDgyOTUyfQ.J-a_AuLU4mrL6cCb2-paFXupMZ9G4-3mbYAyfvuoRAo';
  AuthInterceptor(this._tokenProvider);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenProvider.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers[ApiHeaders.token] = token;
    }else{
      options.headers[ApiHeaders.token] = defToken;
    }
    handler.next(options);
  }
}
