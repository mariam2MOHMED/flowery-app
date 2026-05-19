import 'dart:io';

import 'package:flowerecommeric/features/profile/api/model/edit_profile/edit_profile_request.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_request.dart';

sealed class ProfileIntent{
  const ProfileIntent();
}
final class GetProfileUserIntent implements ProfileIntent{
  const GetProfileUserIntent();
}
final class GetAboutUsSectionIntent implements ProfileIntent{
 final String languageCode;
  const GetAboutUsSectionIntent(this.languageCode);
}
final class UploadPhotoIntent implements ProfileIntent{

  const UploadPhotoIntent();
}

final class EditProfileUserIntent implements ProfileIntent{

  const EditProfileUserIntent();
}
final class IsTypingPasswordIntent implements ProfileIntent{

  const IsTypingPasswordIntent();
}
final class ChangePasswordIntent implements ProfileIntent{
  final ResetPasswordRequest request;
  const ChangePasswordIntent(this.request);
}