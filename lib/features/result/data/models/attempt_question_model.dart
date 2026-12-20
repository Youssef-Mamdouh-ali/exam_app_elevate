import 'attempt_answer_model.dart';

class AttemptQuestionModel {
  final String id;
  final String text;
  final bool isMultiple;
  final List<AttemptAnswerModel> answers;
  final List<String> correctKeys;
  final List<String> selectedKeys;

  const AttemptQuestionModel({
    required this.id,
    required this.text,
    required this.isMultiple,
    required this.answers,
    required this.correctKeys,
    required this.selectedKeys,
  });
}
