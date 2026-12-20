import 'dart:async';

import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/configure/base_state/base_state.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/use_cases/get_attempts_use_case.dart';
import 'package:exam_app_elevate/features/result/domain/use_cases/watch_attempts_use_case.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/cubit/results_events.dart';
import 'package:exam_app_elevate/features/result/presentation/results_list/cubit/results_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultsCubit extends Cubit<ResultsState> {
  final GetAttemptsUseCase _getAttemptsUseCase;
  final WatchAttemptsUseCase _watchAttemptsUseCase;
  StreamSubscription<void>? _subscription;

  ResultsCubit(this._getAttemptsUseCase, this._watchAttemptsUseCase)
    : super(const ResultsState()) {
    _subscription = _watchAttemptsUseCase().listen((_) => _load());
  }

  void doEvent(ResultsEvent event) {
    switch (event) {
      case LoadResultsEvent():
        _load();
    }
  }

  Future<void> _load() async {
    final hasData = state.attemptsState.data != null;

    if (!hasData) {
      emit(
        state.copyWith(
          attemptsState: const BaseState<List<ExamAttemptEntity>>(
            isLoading: true,
          ),
        ),
      );
    }

    final result = await _getAttemptsUseCase();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<List<ExamAttemptEntity>>():
        emit(
          state.copyWith(
            attemptsState: BaseState<List<ExamAttemptEntity>>(
              data: result.data,
            ),
          ),
        );
      case ErrorBaseResponse<List<ExamAttemptEntity>>():
        emit(
          state.copyWith(
            attemptsState: BaseState<List<ExamAttemptEntity>>(
              errMsg: result.message,
            ),
          ),
        );
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
