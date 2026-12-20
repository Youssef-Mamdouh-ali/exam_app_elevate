import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';

class AnswersState extends Equatable {
  final BaseState<ExamAttemptEntity> attemptState;

  const AnswersState({
    this.attemptState = const BaseState<ExamAttemptEntity>(isLoading: true),
  });

  AnswersState copyWith({BaseState<ExamAttemptEntity>? attemptState}) {
    return AnswersState(attemptState: attemptState ?? this.attemptState);
  }

  @override
  List<Object?> get props => [attemptState];
}