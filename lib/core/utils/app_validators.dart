import 'package:exam_app_elevate/core/constants/app_strings/validation_strings.dart';

class AppValidators {
  AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[\w\.\-+]+@([\w\-]+\.)+[\w\-]{2,}$',
  );

  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$',
  );

  static final RegExp _newPasswordRegex = RegExp(r'^[A-Z][a-z0-9]{3,8}$');

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.invalidUsername;
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.invalidName;
    }
    return null;
  }

  static final RegExp _phoneNumberRegex = RegExp(r'^01[0125][0-9]{8}$');

  static String? validatePhoneNumber(String? value) {
    final phone = value?.trim() ?? '';
    if (!_phoneNumberRegex.hasMatch(phone)) {
      return ValidationStrings.invalidPhoneNumber;
    }
    return null;
  }

  static bool isValidEmail(String email) => _emailRegex.hasMatch(email.trim());

  static bool isValidPassword(String password) =>
      _passwordRegex.hasMatch(password);

  static String? email(String? value) {
    if (value == null || !isValidEmail(value)) {
      return ValidationStrings.invalidEmail;
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || !isValidPassword(value)) {
      return ValidationStrings.invalidPassword;
    }
    return null;
  }

  static String? newPassword(String? value) {
    if (value == null || !_newPasswordRegex.hasMatch(value)) {
      return ValidationStrings.invalidNewPassword;
    }
    return null;
  }

  static String? requiredField(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.fieldRequired;
    }
    return null;
  }

  static String? Function(String?) confirmPassword(String original) {
    return (value) {
      if (value != original) return ValidationStrings.passwordsDoNotMatch;
      return null;
    };
  }
}
