import 'package:equatable/equatable.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';

import '../../domain/entity/user_profile_entity.dart';

class ProfileState extends Equatable{
 final StateStatus<UserProfileData>userProfileStateStatus;
 final StateStatus<List<AboutSection>>aboutUsStateStatus;

 const ProfileState({
   this.userProfileStateStatus=const StateStatus.initial(),
   this.aboutUsStateStatus=const StateStatus.initial()
});
 ProfileState copyWith({
   StateStatus<UserProfileData>?userProfileStateStatus,
   StateStatus<List<AboutSection>>?aboutUsStateStatus
}){
   return ProfileState(
     userProfileStateStatus: userProfileStateStatus??this.userProfileStateStatus,
     aboutUsStateStatus: aboutUsStateStatus??this.aboutUsStateStatus
   );
 }
  @override
  List<Object?> get props => [userProfileStateStatus,aboutUsStateStatus];

}