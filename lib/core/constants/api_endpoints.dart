class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://exam.elevateegy.com/';

  // Auth
  static const String forgotPassword = 'api/v1/auth/forgotPassword';
  static const String verifyResetCode = 'api/v1/auth/verifyResetCode';
  static const String resetPassword = 'api/v1/auth/resetPassword';

  // Explore
  static const String getAllSubjects = 'api/v1/subjects';
  static const String getAllExams = 'api/v1/exams';


  // Exam
  static const String getQuestions = 'api/v1/questions';
  static const checkQuestions = 'api/v1/questions/check';
}
