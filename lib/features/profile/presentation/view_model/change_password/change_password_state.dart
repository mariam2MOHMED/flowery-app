import 'package:equatable/equatable.dart';
import 'package:flowerecommeric/core/state_status/state_status.dart';
import 'package:flutter/cupertino.dart';

import '../../../api/model/reset_password/reset_password_response.dart';

class ChangePasswordState extends Equatable{
  final StateStatus<ResetPasswordResponse>changePasswordStateStatus;
  final bool isTypingPassword;
  final bool obsecureCurrentPassword;
  final bool obsecureNewPassword;
  final bool obsecureConfirmPassword;
final AutovalidateMode autovalidateMode;
  const ChangePasswordState({
    this.changePasswordStateStatus=const StateStatus.initial(),
  this.isTypingPassword=false,
    this.obsecureConfirmPassword=true,
    this.obsecureNewPassword=true,
    this.obsecureCurrentPassword=true,
    this.autovalidateMode=AutovalidateMode.disabled

});
ChangePasswordState copyWith({
  StateStatus<ResetPasswordResponse>?changePasswordStateStatus,
  bool? isTypingPassword,
  bool? obsecureCurrentPassword,
   bool? obsecureNewPassword,
   bool? obsecureConfirmPassword,
  AutovalidateMode? autovalidateMode
}){
  return ChangePasswordState(
      changePasswordStateStatus: changePasswordStateStatus??this.changePasswordStateStatus,
      isTypingPassword: isTypingPassword??this.isTypingPassword,
    obsecureCurrentPassword: obsecureCurrentPassword??this.obsecureCurrentPassword,
    obsecureNewPassword: obsecureNewPassword??this.obsecureNewPassword,
    obsecureConfirmPassword: obsecureConfirmPassword??this.obsecureConfirmPassword,
autovalidateMode: autovalidateMode??this.autovalidateMode
  );
}
  @override
  List<Object?> get props => [
    changePasswordStateStatus,
    isTypingPassword,

    obsecureCurrentPassword,
    obsecureNewPassword,
    obsecureConfirmPassword,
    autovalidateMode
  ];
}