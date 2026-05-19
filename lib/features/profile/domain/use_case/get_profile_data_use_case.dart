import 'package:flowerecommeric/core/result/result.dart';
import 'package:injectable/injectable.dart';

import '../entity/user_profile_entity.dart';
import '../repo/profile_repo.dart';

@injectable
class GetProfileDataUseCase{
  final ProfileRepo _profileRepo;
  const GetProfileDataUseCase(this._profileRepo);
  Future<Result<UserProfileEntity>> getUserData() async{
    return await _profileRepo.getUserData();
  }
}