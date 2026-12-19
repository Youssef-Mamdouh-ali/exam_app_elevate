import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/answer_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/question_type.dart';

class QuestionEntity extends Equatable {
  final String id;
  final String question;
  final List<AnswerEntity> answers;
  final QuestionType type;
  final int examDuration;
  final String correct;

  const QuestionEntity({
    required this.id,
    required this.question,
    required this.answers,
    required this.type,
    required this.examDuration,
    required this.correct,
  });

  List<String> get correctKeys => correct
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  bool get isMultiple =>
      type == QuestionType.multipleChoice || correctKeys.length > 1;

  @override
  List<Object?> get props => [
    id,
    question,
    answers,
    type,
    examDuration,
    correct,
  ];
}
