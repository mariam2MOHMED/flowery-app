import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../../api/model/edit_profile/edit_profile_request.dart';
import '../entity/user_profile_entity.dart';
import '../repo/profile_repo.dart';

@injectable
class EditProfileUseCase {
  final ProfileRepo _profileRepo;
  const EditProfileUseCase(this._profileRepo);
  Future<Result<UserProfileEntity>> editProfile(EditProfileRequest request)async{
    return await _profileRepo.editProfile(request);
  }
}