import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/update_profile_params.dart';

class EditProfileState extends Equatable {
  final BaseState<UserEntity> profileState;

  final UserEntity? edited;

  final BaseState<UserEntity> updateState;

  const EditProfileState({
    this.profileState = const BaseState<UserEntity>(),
    this.edited,
    this.updateState = const BaseState<UserEntity>(),
  });

  bool get hasChanges {
    final user = profileState.data;
    final current = edited;
    if (user == null || current == null) return false;
    return !UpdateProfileParams.diff(user, current).isEmpty;
  }

  EditProfileState copyWith({
    BaseState<UserEntity>? profileState,
    UserEntity? edited,
    BaseState<UserEntity>? updateState,
  }) {
    return EditProfileState(
      profileState: profileState ?? this.profileState,
      edited: edited ?? this.edited,
      updateState: updateState ?? this.updateState,
    );
  }

  @override
  List<Object?> get props => [profileState, edited, updateState];
}
