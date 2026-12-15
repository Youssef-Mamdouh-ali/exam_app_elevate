import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/change_password_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'change_password_event.dart';
import 'change_password_state.dart';

@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ChangePasswordUseCase _changePasswordUseCase;

  ChangePasswordCubit(this._changePasswordUseCase)
      : super(const ChangePasswordState());

  void doEvent(ChangePasswordEvent event) {
    switch (event) {
      case SubmitChangePasswordEvent():
        _submit(event);
      case CurrentPasswordEditedEvent():
        if (state.changeState.errMsg != null) {
          emit(state.copyWith(changeState: const BaseState<bool>()));
        }
    }
  }

  Future<void> _submit(SubmitChangePasswordEvent event) async {
    if (state.changeState.isLoading) return;
    emit(state.copyWith(changeState: const BaseState<bool>(isLoading: true)));

    final result = await _changePasswordUseCase(event.params);
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<void>():
        emit(state.copyWith(changeState: const BaseState<bool>(data: true)));
      case ErrorBaseResponse<void>():
        emit(state.copyWith(
          changeState: BaseState<bool>(errMsg: result.message),
        ));
    }
  }
}
