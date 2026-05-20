import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/l10n/app_localizations.dart';
import '../../../../../core/validator/validator.dart';
class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({super.key, required this.currentPassword,
    required this.newPassword,
    required this.confirmssword});
final TextEditingController currentPassword;
  final TextEditingController newPassword;
  final TextEditingController confirmssword;

  @override
  Widget build(BuildContext context) {
    return
      BlocBuilder<ChangePasswordCubit,ChangePasswordState>(
        builder: (context,state) {
          final cubit=context.read<ChangePasswordCubit>();

          return Form(
            key: context.read<ChangePasswordCubit>().changePasswordFormKey,
            autovalidateMode: state.autovalidateMode,
            child: Column(
                children:[
                  TextFormField(
                      validator: (value)=>Validator.validatePassword(context, value),
                      keyboardType: TextInputType.visiblePassword,

                      contextMenuBuilder:
                          (context, editableTextState) {
                        return const SizedBox.shrink();
                      },
                      enableSuggestions: false,
                      autocorrect: false,
                 obscureText: state.obsecureCurrentPassword,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.currentPassword,
                        hintText:AppLocalizations.of(context)!.currentPassword,
                        suffixIcon: IconButton(onPressed: (){
                          cubit.doIntent(intent: const ToggleCurrentPasswordVisibilityIntent());
                        }, icon: Icon(state.obsecureCurrentPassword?
                        Icons.visibility: Icons.visibility_off_outlined))
                      ),
                      onChanged: (value){
                        cubit.doIntent(intent: IsTypingPasswordIntent());
                      },
                      controller:currentPassword
                  ),
                  SizedBox(height: 16.0,),
                  TextFormField(
                      validator: (value)=>Validator.validatePassword(context, value),
                      contextMenuBuilder:
                          (context, editableTextState) {
                        return const SizedBox.shrink();
                      },
                      obscureText: state.obsecureNewPassword,
                      keyboardType: TextInputType.visiblePassword,
                      enableSuggestions: false,
                      autocorrect: false,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.newPassword,
                        hintText:AppLocalizations.of(context)!.newPassword,
                          suffixIcon: IconButton(onPressed: (){
                            cubit.doIntent(intent: const ToggleNewPasswordVisibilityIntent());
                          }, icon: Icon(state.obsecureNewPassword?
                          Icons.visibility: Icons.visibility_off_outlined))
                      ),
                      onChanged: (value){
                        cubit.doIntent(intent: IsTypingPasswordIntent());
                      },
                      controller:newPassword
                  ),
                  SizedBox(height: 16.0,),
                  TextFormField(
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: state.obsecureConfirmPassword,
                      validator: (value)=>Validator.validateConfirmPassword(context, value ,newPassword.text),
                      contextMenuBuilder:
                          (context, editableTextState) {
                        return const SizedBox.shrink();
                      },
            enableSuggestions: false,
                      autocorrect: false,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.confirmPassword,
                        hintText:AppLocalizations.of(context)!.confirmPassword,
                          suffixIcon: IconButton(onPressed: (){
                            cubit.doIntent(intent: const ToggleNewConfirmPasswordVisibilityIntent());
                          }, icon: Icon(state.obsecureConfirmPassword?
                          Icons.visibility: Icons.visibility_off_outlined))
                      ),
                      onChanged: (value){
                        cubit.doIntent(intent: IsTypingPasswordIntent());
                      },
                      controller:confirmssword
                  ),
                ]
            ),
          );
        }
      );
  }
}
