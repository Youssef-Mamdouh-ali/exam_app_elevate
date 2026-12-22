import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/core/constants/app_strings.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/use_cases/get_attempt_by_exam_id_use_case.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/cubit/answers_events.dart';
import 'package:exam_app_elevate/features/result/presentation/answers/cubit/answers_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AnswersCubit extends Cubit<AnswersState> {
  final GetAttemptByExamIdUseCase _getAttemptByIdUseCase;

  AnswersCubit(this._getAttemptByIdUseCase) : super(const AnswersState());

  void doEvent(AnswersEvent event) {
    switch (event) {
      case LoadAnswersEvent():
        _load(event.examId);
    }
  }

  Future<void> _load(String examId) async {
    emit(
      state.copyWith(
        attemptState: const BaseState<ExamAttemptEntity>(isLoading: true),
      ),
    );

    final result = await _getAttemptByIdUseCase(examId);
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<ExamAttemptEntity?>():
        final attempt = result.data;
        emit(
          state.copyWith(
            attemptState: attempt == null
                ? const BaseState<ExamAttemptEntity>(
              errMsg: AppStrings.attemptNotFound,
            )
                : BaseState<ExamAttemptEntity>(data: attempt),
          ),
        );
      case ErrorBaseResponse<ExamAttemptEntity?>():
        emit(
          state.copyWith(
            attemptState: BaseState<ExamAttemptEntity>(errMsg: result.message),
          ),
        );
    }
  }
}