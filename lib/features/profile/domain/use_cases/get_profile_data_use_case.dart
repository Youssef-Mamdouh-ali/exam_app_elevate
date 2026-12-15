import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/repo/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfileDataUseCase {
  final ProfileRepo _profileRepo;

  GetProfileDataUseCase(this._profileRepo);

  Future<BaseResponse<UserEntity>> call() => _profileRepo.getProfile();
}
