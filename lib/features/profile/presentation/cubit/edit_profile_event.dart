import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';

sealed class EditProfileEvent {}

class LoadProfileEvent extends EditProfileEvent {}

class ProfileFieldsChangedEvent extends EditProfileEvent {
  final UserEntity edited;

  ProfileFieldsChangedEvent(this.edited);
}

class SubmitProfileEvent extends EditProfileEvent {}
