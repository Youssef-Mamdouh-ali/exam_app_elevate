import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/result/domain/entities/exam_attempt_entity.dart';
import 'package:exam_app_elevate/features/result/domain/repo/results_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAttemptByIdUseCase {
  final ResultsRepo _repo;

  GetAttemptByIdUseCase(this._repo);

  Future<BaseResponse<ExamAttemptEntity?>> call(String id) =>
      _repo.getAttemptById(id);
}