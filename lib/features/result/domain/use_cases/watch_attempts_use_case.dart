import 'package:exam_app_elevate/features/result/domain/repo/results_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class WatchAttemptsUseCase {
  final ResultsRepo _repo;

  WatchAttemptsUseCase(this._repo);

  Stream<void> call() => _repo.watchAttempts();
}