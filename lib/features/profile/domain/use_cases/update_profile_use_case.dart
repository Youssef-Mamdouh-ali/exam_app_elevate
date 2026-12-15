import 'package:exam_app_elevate/configure/base_response/base_response.dart';
import 'package:exam_app_elevate/features/auth/domain/entities/user_entity.dart';
import 'package:exam_app_elevate/features/profile/domain/entities/update_profile_params.dart';
import 'package:exam_app_elevate/features/profile/domain/repo/profile_repo.dart';
import 'package:injectable/injectable.dart';


@injectable
class UpdateProfileUseCase {
  final ProfileRepo _profileRepo;

  UpdateProfileUseCase(this._profileRepo);

  Future<BaseResponse<UserEntity>> call(UpdateProfileParams params) {
    return _profileRepo.updateProfile(params);
  }
}
