import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/auth_entity.dart';

class RegisterState extends Equatable {
  final BaseState<AuthEntity> userRegisterState;

  const RegisterState({this.userRegisterState = const BaseState<AuthEntity>()});

  RegisterState copyWith({BaseState<AuthEntity>? userRegisterState}) {
    return RegisterState(
      userRegisterState: userRegisterState ?? this.userRegisterState,
    );
  }

  @override
  List<Object?> get props => [userRegisterState];
}
