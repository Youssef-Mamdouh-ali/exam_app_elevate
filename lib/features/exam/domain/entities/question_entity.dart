import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/answer_entity.dart';

class QuestionEntity extends Equatable {
  final String id;
  final String question;
  final List<AnswerEntity> answers;
  final String type;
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

  List<String> get correctKeys =>
      correct.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();


  bool get isMultiple => type != 'single_choice' || correctKeys.length > 1;

  @override
  List<Object?> get props => [id, question, answers, type, correct];
}