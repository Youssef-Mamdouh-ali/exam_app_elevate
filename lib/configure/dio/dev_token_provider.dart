import 'package:exam_app_elevate/configure/di/app_environment.dart';
import 'package:exam_app_elevate/configure/dio/token_provider.dart';
import 'package:exam_app_elevate/core/constants/app_constant.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: TokenProvider, env: [AppEnvironment.dev])
class DevTokenProvider implements TokenProvider {
  static const _token = String.fromEnvironment(AppConstants.devTokenKey);

  @override
  Future<String?> getToken() async => _token;
}