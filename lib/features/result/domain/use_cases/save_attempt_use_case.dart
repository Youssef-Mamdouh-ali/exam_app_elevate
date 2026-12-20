import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/repo/results_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveAttemptUseCase {
  final ResultsRepo _repo;

  SaveAttemptUseCase(this._repo);

  Future<BaseResponse<void>> call(ExamAttemptEntity attempt) =>
      _repo.saveAttempt(attempt);
}
