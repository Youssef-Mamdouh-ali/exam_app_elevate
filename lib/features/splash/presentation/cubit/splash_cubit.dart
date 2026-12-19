import 'dart:async';

import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/domain/repo/auth_repo.dart';
import 'package:exam_app_elevate/features/splash/presentation/cubit/splash_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'splash_events.dart';
import 'splash_state.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  final AuthRepo _authRepo;

  SplashCubit(this._authRepo) : super(const SplashState());

  static const _minSplashDuration = Duration(seconds: 10);

  final _effectController = StreamController<SplashEffect>.broadcast();
  Stream<SplashEffect> get effects => _effectController.stream;

  void onEvent(SplashEvent event) {
    switch (event) {
      case CheckAuthEvent():
        _checkAuth();
    }
  }

  Future<void> _checkAuth() async {
    final minDelay = Future<void>.delayed(_minSplashDuration);
    final hasToken = await _hasToken();
    await minDelay;

    if (isClosed) return;
    emit(state.copyWith(isLoading: false));
    _effectController.add(
      hasToken ? const NavigateToHome() : const NavigateToLogin(),
    );
  }

  Future<bool> _hasToken() async {
    try {
      final response = await _authRepo.getToken();
      return switch (response) {
        SuccessBaseResponse<String?>(:final data) =>
          data != null && data.isNotEmpty,
        _ => false,
      };
    } catch (error, stackTrace) {
      addError(error, stackTrace);
      return false;
    }
  }

  @override
  Future<void> close() async {
    await _effectController.close();
    return super.close();
  }
}
