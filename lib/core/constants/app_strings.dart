class AppStrings {
  AppStrings._();

  //exam
  static const exam = 'Exam';
  static const next = 'Next';
  static const back = 'Back';
  static const submit = 'Submit';
  static const cancel = 'Cancel';
  static const confirm = 'Confirm';
  static const retry = 'Retry';
  static const noQuestions = 'No questions found';
  static const submitExamTitle = 'Submit exam?';
  static const submitExamMessage = 'Are you sure you want to submit?';
  static const leaveExamTitle = 'Leave exam?';
  static const leaveExamMessage = 'Your progress will be lost.';
  static const timeOut = 'Time out !!';
  static const viewScore = 'View score';
  static const questionProgress = 'Question ';
  static const of = ' of ';

  static String unansweredMessage(int count) =>
      'You have $count unanswered question(s). Submit anyway?';

  //ExamScore
  static const examScore = 'Exam score';
  static const yourScore = 'Your score';
  static const correct = 'Correct';
  static const incorrect = 'Incorrect';
  static const showResults = 'Show results';
  static const startAgain = 'Start again';

  // Splash
  static const String splashTitle = 'Exam';

  // Login

  static const String login = 'Login';
  static const String email = 'Email';
  static const String enterEmail = 'Enter your email';
  static const String password = 'Password';
  static const String enterPassword = 'Enter your password';
  static const String invalidEmail = 'This Email is not valid';
  static const String rememberMe = 'Remember me';
  static const String forgetPassword = 'Forget password?';
  static const String donotHaveAccount = "Don't have an account?";
  static const String signUp = 'Sign up';
  static const String fontName = 'Roboto';
  static const String message = 'message';
  static const String userName = 'Username';
  static const String enterUserName = 'Enter your username';
  static const String firstName = 'First  name';
  static const String enterFirstName = 'Enter your first name';
  static const String lastName = 'Last name';
  static const String enterLastName = 'Enter your last name';
  static const String confirmPassword = 'Confirm password';
  static const String enterConfirmPassword = 'Enter your confirm password';
  static const String phoneNumber = 'Phone number';
  static const String enterPhoneNumber = 'Enter your phone number';
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String invalidName = 'Name is not valid';
  static const String invalidPhoneNumber = 'Phone number is not valid';

  // Success
  static const String successLogin = 'Success Login';

  // Errors
  static const String noInternet =
      'No internet connection, please check your network';
  static const String timeout = 'Connection timed out, please try again';
  static const String requestCancelled = 'Request was cancelled';
  static const String badCertificate = 'Secure connection failed';
  static const String unexpectedError = 'Unexpected error, please try again';
  static const String somethingWentWrong = 'Something went wrong';

  // Forget password
  static const String forgetPasswordTitle = 'Forget password';
  static const String forgetPasswordSubtitle =
      'Please enter your email associated to your account';
  static const String continueText = 'Continue';

  // Verify code
  static const String emailVerification = 'Email verification';
  static const String verifyCodeSubtitle =
      'Please enter your code that send to your email address';
  static const String didNotReceiveCode = "Didn't receive code?";
  static const String resend = 'Resend';
  static const String invalidCode = 'Invalid code';

  // Reset password
  static const String resetPasswordTitle = 'Reset password';
  static const String resetPasswordSubtitle =
      'Password must not be empty and must contain 6 characters with upper case letter and one number at least';
  static const String newPassword = 'New password';
  static const String enterNewPassword = 'Enter your password';

  static const String invalidPassword = 'Password is not valid';
  static const String passwordsDoNotMatch = 'Passwords do not match';

  // Layout
  static const String exploreTab = 'Explore';
  static const String resultTab = 'Result';
  static const String profileTab = 'Profile';

  // Explore
  static const String survey = 'Survey';
  static const String search = 'Search';
  static const String browseBySubject = 'Browse by subject';
  static const String noSubjectsFound = 'No subjects found';

  // Subject exams
  static const String noExamsAvailable = 'No exams available';
  static const String question = 'Question';
  static const String minutes = 'Minutes';

  // Start exam
  static const String instructions = 'Instructions';
  static const String start = 'Start';
  static const List<String> examInstructions = [
    'Lorem ipsum dolor sit amet consectetur.',
    'Lorem ipsum dolor sit amet consectetur.',
    'Lorem ipsum dolor sit amet consectetur.',
    'Lorem ipsum dolor sit amet consectetur.',
  ];

  //Answers
  static const answers = 'Answers';
  static const attemptNotFound = 'Result not found';

  //Results
  static const results = 'Results';
  static const noResultsYet = 'No results yet';
  static const questions = 'Question';
  static const correctAnswersIn = 'corrected answers in';
  static const min = 'min.';
}
