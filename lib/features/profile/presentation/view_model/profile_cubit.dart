import 'package:flowerecommeric/core/errors/response_exceptions.dart';
import 'package:flowerecommeric/core/result/result.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flowerecommeric/features/profile/domain/entity/about_us/about_section.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile_states.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entity/user_profile_entity.dart';
import '../../domain/use_case/get_about_us_use_case.dart';
import '../../domain/use_case/get_profile_data_use_case.dart';
@injectable
class ProfileCubit extends Cubit<ProfileState>{
  final GetProfileDataUseCase  _getProfileDataUseCase;
  final GetAboutUsUseCase _aboutUsUseCase;
  ProfileCubit(this._getProfileDataUseCase,this._aboutUsUseCase):super(const ProfileState());
  Future<void>doIntent({required ProfileIntent intent})async {
    switch(intent){

      case GetProfileUserIntent():
        _getProfileData();
      case GetAboutUsSectionIntent():
        _getAboutUsSection(intent.languageCode);
    }
  }

  void _getProfileData()async {
    emit(state.copyWith(
      userProfileStateStatus: const StateStatus.loading()
    ));
    final result=await _getProfileDataUseCase.getUserData();
    switch(result){

      case SuccessResult<UserProfileData>():
        emit(state.copyWith(
          userProfileStateStatus: StateStatus.success(result.data)
        ));
      case FailedResult<UserProfileData>():
        emit(state.copyWith(
            userProfileStateStatus: StateStatus.failure(ResponseException(
                message: result.error))
        ));
    }
  }

  void _getAboutUsSection(String languageCode) async{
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

}