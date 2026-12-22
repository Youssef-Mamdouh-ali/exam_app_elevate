import 'local_answer_model.dart';

class LocalQuestionModel {
  final String id;
  final String question;
  final List<LocalAnswerModel> answers;
  final String type;
  final int examDuration;
  final String correct;
  final List<String> selectedKeys;

  const LocalQuestionModel({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.examDuration,
    required this.correct,
    required this.selectedKeys,
  });
}