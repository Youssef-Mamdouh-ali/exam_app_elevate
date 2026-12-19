import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/subject_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_all_subjects_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/cubit/explore_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/explore/cubit/explore_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExploreCubit extends Cubit<ExploreState> {
  final GetAllSubjectsUseCase _getAllSubjectsUseCase;

  ExploreCubit(this._getAllSubjectsUseCase) : super(const ExploreState());

  void doEvent(ExploreEvent event) {
    switch (event) {
      case GetSubjectsEvent():
        _getSubjects();
      case SearchSubjectsEvent():
        emit(state.copyWith(query: event.query));
    }
  }

  Future<void> _getSubjects() async {
    emit(
      state.copyWith(
        subjectsState: const BaseState<List<SubjectEntity>>(isLoading: true),
      ),
    );
    final result = await _getAllSubjectsUseCase();
    switch (result) {
      case SuccessBaseResponse<List<SubjectEntity>>():
        emit(
          state.copyWith(
            subjectsState: BaseState<List<SubjectEntity>>(data: result.data),
          ),
        );
      case ErrorBaseResponse<List<SubjectEntity>>():
        emit(
          state.copyWith(
            subjectsState: BaseState<List<SubjectEntity>>(
              errMsg: result.message,
            ),
          ),
        );
    }
  }
}
