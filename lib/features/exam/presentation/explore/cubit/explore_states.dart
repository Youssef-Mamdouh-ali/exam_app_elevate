import 'package:equatable/equatable.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';

class ExploreState extends Equatable {
  final BaseState<List<SubjectEntity>> subjectsState;
  final String query;

  const ExploreState({
    this.subjectsState = const BaseState<List<SubjectEntity>>(),
    this.query = '',
  });

  List<SubjectEntity> get filteredSubjects {
    final all = subjectsState.data ?? [];
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all;
    return all.where((s) => s.name.toLowerCase().contains(q)).toList();
  }

  ExploreState copyWith({
    BaseState<List<SubjectEntity>>? subjectsState,
    String? query,
  }) {
    return ExploreState(
      subjectsState: subjectsState ?? this.subjectsState,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => [subjectsState, query];
}
