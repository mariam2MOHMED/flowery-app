import 'dart:io';

import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/features/profile/api/model/edit_profile/edit_profile_request.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_request.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_response.dart';
import 'package:flowerecommeric/features/profile/api/model/upload_profile_response.dart';
import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';
import 'package:image_picker/image_picker.dart';

import 'package:injectable/injectable.dart';

import '../../domain/entity/user_profile_entity.dart';
import '../../domain/repo/profile_repo.dart';
import '../data_source/profile_data_soure.dart';

@Injectable(as:ProfileRepo )
class ProfileRepoeImpl implements ProfileRepo{
  final ProfileDataSource _profileDataSource;
  const ProfileRepoeImpl(this._profileDataSource);
  @override
  Future<Result<UserProfileEntity>> getUserData() async{
    return await _profileDataSource.getUserData();
  }

  @override
  Future<Result<List<AboutSection>>> getAboutSections(String languageCode) async {
   return await _profileDataSource.getAboutSections(languageCode);
  }

  @override
  Future<Result<UploadProfilePhotoResponse>> uploadPhoto(XFile  photo) async{
  return await _profileDataSource.uploadPhoto(photo);
  }

  @override
  Future<Result<UserProfileEntity>> editProfile(EditProfileRequest request) async{
    return await _profileDataSource.editProfile(request);
  }

  @override
  Future<Result<ResetPasswordResponse>> changePassword(ResetPasswordRequest request)async {
    return await _profileDataSource.changePassword(request);
  }

}