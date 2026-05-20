
import 'package:flowerecommeric/core/errors/response_exceptions.dart';
import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flowerecommeric/features/profile/api/model/edit_profile/edit_profile_request.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_request.dart';
import 'package:flowerecommeric/features/profile/api/model/reset_password/reset_password_response.dart';
import 'package:flowerecommeric/features/profile/api/model/upload_profile_response.dart';
import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';
import 'package:flowerecommeric/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:flowerecommeric/features/profile/domain/use_case/edit_profile_use_case.dart';
import 'package:flowerecommeric/features/profile/domain/use_case/upload_photo_use_case.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_states.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:image_picker/image_picker.dart';
import '../../../domain/entity/user_profile_entity.dart';
import '../../../domain/use_case/get_about_us_use_case.dart';
import '../../../domain/use_case/get_profile_data_use_case.dart';
@injectable
class ProfileCubit extends Cubit<ProfileState>{
  final GetProfileDataUseCase  _getProfileDataUseCase;
  final ImagePicker _image=ImagePicker();
  final GetAboutUsUseCase _aboutUsUseCase;
  final UploadPhotoUseCase _photoUseCase;
  final EditProfileUseCase _editProfileUseCase;

  late TextEditingController firstName;
  late TextEditingController lastName;
  late TextEditingController email;
  late TextEditingController phone;


  ProfileCubit(this._getProfileDataUseCase,this._aboutUsUseCase,this._photoUseCase,
     this._editProfileUseCase):super(const ProfileState()) {
  firstName = TextEditingController();
  lastName = TextEditingController();
  email = TextEditingController();
  phone = TextEditingController();

  }
  Future<void> doIntent({required ProfileIntent intent}) async {
    switch (intent) {
      case GetProfileUserIntent():
        await _getProfileData();
        break;

      case GetAboutUsSectionIntent():
        await _getAboutUsSection(intent.languageCode);
        break;

      case UploadPhotoIntent():
        await _uploadPhoto();
        break;

      case EditProfileUserIntent():
        await _editProfile();
        break;

    }
  }


  Future<void> _getProfileData()async {
    emit(state.copyWith(
      userProfileStateStatus: const StateStatus.loading()
    ));
    final result=await _getProfileDataUseCase.getUserData();
    switch(result){

      case SuccessResult<UserProfileEntity>():
        _updateControllers(result.data);
        emit(state.copyWith(
          userProfileStateStatus: StateStatus.success(result.data)
        ));


      case FailedResult<UserProfileEntity>():
        emit(state.copyWith(
            userProfileStateStatus: StateStatus.failure(ResponseException(
                message: result.error))
        ));
    }
  }

  Future<void> _getAboutUsSection(String languageCode) async{
    final result=await _aboutUsUseCase.getAboutSections(languageCode);
    switch(result){

      case SuccessResult<List<AboutSection>>():
        emit(state.copyWith(
          aboutUsStateStatus: StateStatus.success(result.data)
        ));
      case FailedResult<List<AboutSection>>():
        emit(state.copyWith(
            aboutUsStateStatus: StateStatus.failure(ResponseException(
                message: result.error))
        ));
    }
  }

  Future<void> _uploadPhoto() async{
    final XFile? pickedFile =
    await _image.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1024,
      maxHeight: 1024,
    );

    if (pickedFile == null) return;

    emit(state.copyWith(
      uploadPhotoStateStatus:const StateStatus.loading()
    ));
    final result=await _photoUseCase.uploadPhoto(pickedFile);

switch(result){
  case SuccessResult<UploadProfilePhotoResponse>():
    emit(state.copyWith(
      uploadPhotoStateStatus: StateStatus.success(result.data.message)
    ));
   await  _getProfileData();
  case FailedResult<UploadProfilePhotoResponse>():
    emit(state.copyWith(
        uploadPhotoStateStatus: StateStatus.failure(ResponseException(message: result.error))
    ));
}
  }
  void _updateControllers(UserProfileEntity data) {
    firstName.text = data.firstName ?? '';
    lastName.text = data.lastName ?? '';
    email.text = data.email ?? '';
    phone.text = data.phone ?? '';

    emit(state.copyWith(userProfileStateStatus: state.userProfileStateStatus));
  }
  Future<void> _editProfile() async{
    EditProfileRequest request=EditProfileRequest(
      firstName: firstName.text.trim(),
      lastName: lastName.text.trim(),
      email: email.text.trim(),
      phone: phone.text.trim(),
    );
    emit(state.copyWith(
                   editProfileStateStatus: StateStatus.loading()
    ));
    final result=await _editProfileUseCase.editProfile(request);
switch(result){

  case SuccessResult<UserProfileEntity>():
    emit(state.copyWith(
      editProfileStateStatus: StateStatus.success(result.data)
    ));
    await _getProfileData();
    break;
  case FailedResult<UserProfileEntity>():
    emit(state.copyWith(
        editProfileStateStatus: StateStatus.failure(ResponseException(message: result.error))
    ));
}
  }

  @override
  Future<void> close() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    phone.dispose();

    return super.close();
  }


}