import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/features/result/domain/entities/attempt_answer_entity.dart';

class AttemptQuestionEntity extends Equatable {
  final String id;
  final String text;
  final bool isMultiple;
  final List<AttemptAnswerEntity> answers;
  final List<String> correctKeys;
  final List<String> selectedKeys;

  const AttemptQuestionEntity({
    required this.id,
    required this.text,
    required this.isMultiple,
    required this.answers,
    required this.correctKeys,
    required this.selectedKeys,
  });

  @override
  List<Object?> get props => [
    id,
    text,
    isMultiple,
    answers,
    correctKeys,
    selectedKeys,
  ];
}