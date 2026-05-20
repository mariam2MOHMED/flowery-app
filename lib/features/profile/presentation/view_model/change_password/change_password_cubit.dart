import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/response_exceptions.dart';
import '../../../../../core/local_storage/secure_storage.dart';
import '../../../../../core/result/result.dart';
import '../../../../../core/state_status/state_status.dart';
import '../../../api/model/reset_password/reset_password_request.dart';
import '../../../api/model/reset_password/reset_password_response.dart';
import '../../../domain/use_case/change_password_use_case.dart';
@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState>{
  final ChangePasswordUseCase _changePasswordUseCase;
  late TextEditingController currentPassword;
  late TextEditingController newPassword;
  late TextEditingController confirmnewPassword;
  late GlobalKey<FormState> changePasswordFormKey;


  final SecureStorageService _secureStorageService;
  ChangePasswordCubit(this._changePasswordUseCase,this._secureStorageService)
      :super(const ChangePasswordState()){
    currentPassword=TextEditingController();
    newPassword=TextEditingController();
    confirmnewPassword=TextEditingController();
    changePasswordFormKey=GlobalKey<FormState>();
  }
  Future<void> doIntent({required ChangePasswordIntent intent}) async {
    switch (intent) {

      case IsTypingPasswordIntent():
        _isTyping();
        break;
      case ChangePasswordSubmitFormIntent():
        _changePassword();
      case ToggleCurrentPasswordVisibilityIntent():
        _toggleCurrentPassword();
      case ToggleNewPasswordVisibilityIntent():
        _toggleNewPassword();
      case ToggleNewConfirmPasswordVisibilityIntent():
        _toggleNewConfirmPassword();
      case ValidateModeIntent():
        _enableAutoValidateMode();
    }}
  Future<void> _changePassword() async{

    ResetPasswordRequest request=ResetPasswordRequest(
      password: currentPassword.text.trim(),
      newPassword: newPassword.text.trim(),
    );
    if(state.autovalidateMode !=AutovalidateMode.always){
      _enableAutoValidateMode();
    }
    if(!changePasswordFormKey.currentState!.validate()){
      return;
    }
    if (newPassword.text != confirmnewPassword.text) {
      emit(state.copyWith(
        changePasswordStateStatus: StateStatus.failure(
          ResponseException(message: "passwords Not Match"),
        ),
      ));
      return;
    }
    emit(state.copyWith(
        changePasswordStateStatus: const StateStatus.loading()
    ));
    final result=await _changePasswordUseCase.changePassword(request);
    switch(result){

      case SuccessResult<ResetPasswordResponse>():
        final token = result.data.token;

        if (token != null && token.isNotEmpty) {
          await _secureStorageService.saveToken(token);
        }
        emit(state.copyWith(
            changePasswordStateStatus: StateStatus.success(result.data)
        ));
      case FailedResult<ResetPasswordResponse>():
        emit(state.copyWith(
            changePasswordStateStatus: StateStatus.failure(ResponseException(message: result.error))
        ));
    }
  }
  void _isTyping() {
    final isFilled=currentPassword.text.isNotEmpty &&newPassword.text.isNotEmpty && confirmnewPassword.text.isNotEmpty;
    emit(state.copyWith(
        isTypingPassword: isFilled
    ));
  }



  void _toggleCurrentPassword() {
    emit(state.copyWith(
      obsecureCurrentPassword: !state.obsecureCurrentPassword
    ));
  }

  void _toggleNewPassword() {
    emit(state.copyWith(
        obsecureNewPassword: !state.obsecureNewPassword
    ));
  }

  void _toggleNewConfirmPassword() {
    emit(state.copyWith(
        obsecureConfirmPassword: !state.obsecureConfirmPassword
    ));
  }

  void _enableAutoValidateMode() {
    if (state.autovalidateMode != AutovalidateMode.always) {

      emit(state.copyWith(
      autovalidateMode: AutovalidateMode.always
    ));
  }}
  @override
  Future<void> close() {
    currentPassword.dispose();
    newPassword.dispose();
    confirmnewPassword.dispose();
    return super.close();
  }
}