enum QuestionType {
  singleChoice,
  multipleChoice;

  static QuestionType fromApi(String value) => switch (value) {
    'single_choice' => QuestionType.singleChoice,
    _ => QuestionType.multipleChoice,
  };
}
