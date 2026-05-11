import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';

import 'package:injectable/injectable.dart';

import '../../domain/entity/user_profile_entity.dart';
import '../../domain/repo/profile_repo.dart';
import '../data_source/profile_data_soure.dart';

@Injectable(as:ProfileRepo )
class ProfileRepoeImpl implements ProfileRepo{
  final ProfileDataSource _profileDataSource;
  const ProfileRepoeImpl(this._profileDataSource);
  @override
  Future<Result<UserProfileData>> getUserData() async{
    return await _profileDataSource.getUserData();
  }

  @override
  Future<Result<List<AboutSection>>> getAboutSections(String languageCode) async {
   return await _profileDataSource.getAboutSections(languageCode);
  }

}