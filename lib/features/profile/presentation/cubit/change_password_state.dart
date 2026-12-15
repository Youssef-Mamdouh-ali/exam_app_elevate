import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';

class ChangePasswordState extends Equatable {
  final BaseState<bool> changeState;

  const ChangePasswordState({this.changeState = const BaseState<bool>()});

  ChangePasswordState copyWith({BaseState<bool>? changeState}) {
    return ChangePasswordState(changeState: changeState ?? this.changeState);
  }

  @override
  List<Object?> get props => [changeState];
}
