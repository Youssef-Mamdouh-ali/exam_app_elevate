class ChangePasswordParams {
  final String currentPassword;
  final String newPassword;
  final String rePassword;

  const ChangePasswordParams({
    required this.currentPassword,
    required this.newPassword,
    required this.rePassword,
  });
}
