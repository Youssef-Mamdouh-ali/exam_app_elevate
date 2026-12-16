import 'package:equatable/equatable.dart';

class AnswerSubmission extends Equatable {
  final String questionId;
  final String answer;

  const AnswerSubmission({required this.questionId, required this.answer});

  @override
  // TODO: implement props
  List<Object?> get props => [questionId, answer];
}