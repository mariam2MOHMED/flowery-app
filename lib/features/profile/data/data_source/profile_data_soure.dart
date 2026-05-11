import 'package:flowerecommeric/core/result/result.dart';

import '../../api/model/about_us/about_us_model.dart';
import '../../domain/entity/user_profile_entity.dart';

abstract interface class ProfileDataSource{
  Future<Result<UserProfileData>>getUserData();
  Future<Result<List<AboutUsModel>>> getAboutSections(String languageCode);
}