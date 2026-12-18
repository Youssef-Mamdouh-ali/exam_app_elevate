import 'package:exam_app_elevate/features/profile/domain/entities/change_password_params.dart';

sealed class ChangePasswordEvent {}

class SubmitChangePasswordEvent extends ChangePasswordEvent {
  final ChangePasswordParams params;

  SubmitChangePasswordEvent(this.params);
}
