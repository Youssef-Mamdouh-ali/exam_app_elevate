import 'package:equatable/equatable.dart';

class SplashState extends Equatable {
  final bool isLoading;

  const SplashState({this.isLoading = true});

  SplashState copyWith({bool? isLoading}) =>
      SplashState(isLoading: isLoading ?? this.isLoading);

  @override
  // TODO: implement props
  List<Object?> get props => [isLoading];
}


