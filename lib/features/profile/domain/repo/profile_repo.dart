
import 'dart:io';

import 'package:image_picker/image_picker.dart';

import '../../../../core/result/result.dart';
import '../../api/model/edit_profile/edit_profile_request.dart';
import '../../api/model/reset_password/reset_password_request.dart';
import '../../api/model/reset_password/reset_password_response.dart';
import '../../api/model/upload_profile_response.dart';
import '../entity/about_us/about_section.dart';
import '../entity/user_profile_entity.dart' show UserProfileEntity;

abstract interface class ProfileRepo{
  Future<Result<UserProfileEntity>>getUserData();
  Future<Result<List<AboutSection>>>getAboutSections(String languageCode);
  Future<Result<UploadProfilePhotoResponse>> uploadPhoto(XFile  photo);
  Future<Result<UserProfileEntity>> editProfile(EditProfileRequest request);
  Future<Result<ResetPasswordResponse>> changePassword(ResetPasswordRequest request);
}