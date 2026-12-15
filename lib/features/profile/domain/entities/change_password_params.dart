class ChangePasswordParams {
  /// Error returned when the current password is wrong.
  static const String invalidPassword = 'Invalid password';

  final String currentPassword;
  final String newPassword;

  const ChangePasswordParams({
    required this.currentPassword,
    required this.newPassword,
  });
}
