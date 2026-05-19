import 'dart:io';

import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_request.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_response.dart';
import 'package:image_picker/image_picker.dart';

import '../../api/model/about_us/about_us_model.dart';
import '../../api/model/edit_profile/edit_profile_request.dart';
import '../../api/model/upload_profile_response.dart';
import '../../domain/entity/user_profile_entity.dart';

abstract interface class ProfileDataSource{
  Future<Result<UserProfileEntity>>getUserData();
  Future<Result<List<AboutUsModel>>> getAboutSections(String languageCode);
  Future<Result<UploadProfilePhotoResponse>>uploadPhoto(XFile photo);
  Future<Result<UserProfileEntity>>editProfile( EditProfileRequest request);
  Future<Result<ResetPasswordResponse>>changePassword( ResetPasswordRequest request);
}