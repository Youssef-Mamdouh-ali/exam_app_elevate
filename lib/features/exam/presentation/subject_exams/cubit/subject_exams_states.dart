import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';

class SubjectExamsState extends Equatable {
  final BaseState<List<ExamEntity>> examsState;

  const SubjectExamsState({
    this.examsState = const BaseState<List<ExamEntity>>(),
  });

  SubjectExamsState copyWith({BaseState<List<ExamEntity>>? examsState}) =>
      SubjectExamsState(examsState: examsState ?? this.examsState);

  @override
  List<Object?> get props => [examsState];
}
