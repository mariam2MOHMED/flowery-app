
import '../../../../core/result/result.dart';
import '../entity/about_us/about_section.dart';
import '../entity/user_profile_entity.dart' show UserProfileData;

abstract interface class ProfileRepo{
  Future<Result<UserProfileData>>getUserData();
  Future<Result<List<AboutSection>>>getAboutSections(String languageCode);
}