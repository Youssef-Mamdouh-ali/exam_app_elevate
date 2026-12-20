import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';

class ResultsState extends Equatable {
  final BaseState<List<ExamAttemptEntity>> attemptsState;

  const ResultsState({
    this.attemptsState = const BaseState<List<ExamAttemptEntity>>(
      isLoading: true,
    ),
  });

  Map<String, List<ExamAttemptEntity>> get groupedBySubject {
    final map = <String, List<ExamAttemptEntity>>{};
    for (final attempt in attemptsState.data ?? const <ExamAttemptEntity>[]) {
      map.putIfAbsent(attempt.subjectName, () => []).add(attempt);
    }
    return map;
  }

  ResultsState copyWith({BaseState<List<ExamAttemptEntity>>? attemptsState}) {
    return ResultsState(attemptsState: attemptsState ?? this.attemptsState);
  }

  @override
  List<Object?> get props => [attemptsState];
}
