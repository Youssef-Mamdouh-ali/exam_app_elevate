import 'package:exam_app_elevate/features/profile/domain/entities/change_password_params.dart';

sealed class ChangePasswordEvent {}

class SubmitChangePasswordEvent extends ChangePasswordEvent {
  final ChangePasswordParams params;

  SubmitChangePasswordEvent(this.params);
}

/// Clears the server error once the user edits the current password.
class CurrentPasswordEditedEvent extends ChangePasswordEvent {}
