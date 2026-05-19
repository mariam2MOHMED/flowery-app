import 'package:equatable/equatable.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_response.dart';
import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';
import '../../domain/entity/user_profile_entity.dart';

class ProfileState extends Equatable{
 final StateStatus<UserProfileEntity>userProfileStateStatus;
 final StateStatus<List<AboutSection>>aboutUsStateStatus;
 final StateStatus<UserProfileEntity>editProfileStateStatus;
 final StateStatus<ResetPasswordResponse>changePasswordStateStatus;
 final StateStatus<String>uploadPhotoStateStatus;
 final bool isTypingPassword;
 const ProfileState({
   this.userProfileStateStatus=const StateStatus.initial(),
   this.aboutUsStateStatus=const StateStatus.initial(),
   this.uploadPhotoStateStatus=const StateStatus.initial(),
   this.editProfileStateStatus=const StateStatus.initial(),
   this.changePasswordStateStatus=const StateStatus.initial(),
   this.isTypingPassword=false
});
 ProfileState copyWith({
   StateStatus<UserProfileEntity>?userProfileStateStatus,
   StateStatus<List<AboutSection>>?aboutUsStateStatus,
   StateStatus<String>?uploadPhotoStateStatus,
   StateStatus<UserProfileEntity>?editProfileStateStatus,
   StateStatus<ResetPasswordResponse>?changePasswordStateStatus,
   bool? isTypingPassword
 }){
   return ProfileState(
     userProfileStateStatus: userProfileStateStatus??this.userProfileStateStatus,
     aboutUsStateStatus: aboutUsStateStatus??this.aboutUsStateStatus,
     uploadPhotoStateStatus: uploadPhotoStateStatus??this.uploadPhotoStateStatus,
     editProfileStateStatus: editProfileStateStatus??this.editProfileStateStatus,
     changePasswordStateStatus: changePasswordStateStatus??this.changePasswordStateStatus,
     isTypingPassword: isTypingPassword??this.isTypingPassword
   );
 }
  @override
  List<Object?> get props => [
    userProfileStateStatus,
    isTypingPassword,
    aboutUsStateStatus,
    uploadPhotoStateStatus,
    changePasswordStateStatus,
  editProfileStateStatus];

}