import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/exam/domain/entities/exam_entity.dart';
import 'package:exam_app_elevate/features/exam/domain/use_cases/get_exams_by_subject_use_case.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/cubit/subject_exams_events.dart';
import 'package:exam_app_elevate/features/exam/presentation/subject_exams/cubit/subject_exams_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubjectExamsCubit extends Cubit<SubjectExamsState> {
  final GetExamsBySubjectUseCase _getExamsBySubjectUseCase;

  SubjectExamsCubit(this._getExamsBySubjectUseCase)
    : super(const SubjectExamsState());

  void doEvent(SubjectExamsEvent event) {
    switch (event) {
      case GetExamsEvent():
        _getExams(event.subjectId);
    }
  }

  Future<void> _getExams(String subjectId) async {
    emit(
      state.copyWith(
        examsState: const BaseState<List<ExamEntity>>(isLoading: true),
      ),
    );

    final result = await _getExamsBySubjectUseCase(subjectId);

    switch (result) {
      case SuccessBaseResponse():
        emit(
          state.copyWith(
            examsState: BaseState<List<ExamEntity>>(data: result.data),
          ),
        );
      case ErrorBaseResponse():
        emit(
          state.copyWith(
            examsState: BaseState<List<ExamEntity>>(errMsg: result.message),
          ),
        );
    }
  }
}
