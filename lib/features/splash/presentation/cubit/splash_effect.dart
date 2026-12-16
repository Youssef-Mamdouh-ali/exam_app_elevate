import 'package:equatable/equatable.dart';

sealed class SplashEffect extends Equatable {
  const SplashEffect();
}

class NavigateToHome extends SplashEffect {
  const NavigateToHome();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class NavigateToLogin extends SplashEffect {
  const NavigateToLogin();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}
