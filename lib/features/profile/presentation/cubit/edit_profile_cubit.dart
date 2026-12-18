import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/update_profile_params.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/get_profile_data_use_case.dart';
import 'package:exam_app_elevate/features/profile/domain/use_cases/update_profile_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'edit_profile_event.dart';
import 'edit_profile_state.dart';

@injectable
class EditProfileCubit extends Cubit<EditProfileState> {
  final GetProfileDataUseCase _getProfileUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;

  EditProfileCubit(this._getProfileUseCase, this._updateProfileUseCase)
    : super(const EditProfileState());

  void doEvent(EditProfileEvent event) {
    switch (event) {
      case LoadProfileEvent():
        _load();
      case ProfileFieldsChangedEvent():
        emit(
          state.copyWith(
            edited: event.edited,
            updateState: state.updateState.isLoading
                ? state.updateState
                : const BaseState<UserEntity>(),
          ),
        );
      case SubmitProfileEvent():
        _submit();
    }
  }

  Future<void> _load() async {
    emit(
      state.copyWith(
        profileState: const BaseState<UserEntity>(isLoading: true),
      ),
    );

    final result = await _getProfileUseCase();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<UserEntity>():
        emit(
          state.copyWith(
            profileState: BaseState<UserEntity>(data: result.data),
            edited: result.data,
          ),
        );
      case ErrorBaseResponse<UserEntity>():
        emit(
          state.copyWith(
            profileState: BaseState<UserEntity>(errMsg: result.message),
          ),
        );
    }
  }

  Future<void> _submit() async {
    final user = state.profileState.data;
    final edited = state.edited;
    if (user == null || edited == null) return;
    if (!state.hasChanges || state.updateState.isLoading) return;

    emit(
      state.copyWith(updateState: const BaseState<UserEntity>(isLoading: true)),
    );

    final result = await _updateProfileUseCase(
      UpdateProfileParams.diff(user, edited),
    );
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<UserEntity>():
        emit(
          state.copyWith(
            profileState: BaseState<UserEntity>(data: result.data),
            edited: result.data,
            updateState: BaseState<UserEntity>(data: result.data),
          ),
        );
      case ErrorBaseResponse<UserEntity>():
        emit(
          state.copyWith(
            updateState: BaseState<UserEntity>(errMsg: result.message),
          ),
        );
    }
  }
}
