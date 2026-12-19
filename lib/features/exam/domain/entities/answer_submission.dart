import 'package:equatable/equatable.dart';

class AnswerSubmissionParams extends Equatable {
  final String questionId;
  final String answer;

  const AnswerSubmissionParams({
    required this.questionId,
    required this.answer,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [questionId, answer];
}
