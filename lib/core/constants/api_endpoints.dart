class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://exam.elevateegy.com/api/v1/';

  // Auth
  static const String login = 'auth/signin';
  static const String signup = 'auth/signup';
  static const String forgotPassword = 'auth/forgotPassword';
  static const String verifyResetCode = 'auth/verifyResetCode';
  static const String resetPassword = 'auth/resetPassword';

  // Profile
  static const String profileData = 'auth/profileData';
  static const String updateProfile = 'auth/editProfile';
  static const String changePassword = 'auth/changePassword';

  // Explore
  static const String getAllSubjects = 'subjects';
  static const String getAllExams = 'exams';

  // Exam
  static const String getQuestions = 'questions';
  static const String checkQuestions = 'questions/check';
}
