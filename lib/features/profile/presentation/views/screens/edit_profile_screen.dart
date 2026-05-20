import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_states.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/edit_profile_section.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/password_gender_section.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/user_profile_photo_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/common_widget/snack_bar_widgets.dart';
import '../../../../../core/l10n/app_localizations.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/font_style.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: (){
            Navigator.pop(context, true);
          } ,
          child: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.txtBlack,
            size: 20.0,
          ),
        ),
        title: Text(AppLocalizations.of(context)!.editProfile),
actions: [
  Stack(
    alignment: AlignmentDirectional.topEnd,
    children: [
      const   Icon(CupertinoIcons.bell,size: 28.0,color: AppColors.black,),
      CircleAvatar(
        radius: 8.0,
        backgroundColor: AppColors.red,
        child: Text('3',style: getMediumStyle(color: AppColors.white),),
      )
    ],
  ),
  SizedBox(width: 5.0,)

],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            SizedBox(height: 22.5,),
            UserProfilePhotoSection(),
            SizedBox(height: 26.0,),
            EditProfileSection(),
            SizedBox(height: 16.0,),
            PasswordGenderSection(),
            SizedBox(height: 64.0,),
            BlocListener<ProfileCubit,ProfileState>
              (
                listenWhen: (prev,curr)=>prev.editProfileStateStatus!=curr.editProfileStateStatus,
                listener: (context,state){
                  if (state.editProfileStateStatus.isSuccess) {
                    SnackBarWidgets.showSuccessMessage(
                      message: AppLocalizations.of(context)!.profileUpdatedSuccessfully,
                      context: context,
                    );

                  }
                  if (state.editProfileStateStatus.isFailure) {
                    SnackBarWidgets.showErrorMessage(
                      message: state.editProfileStateStatus.error!.message,
                      context: context,
                    );
                  }},
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: AppColors.pink,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusDirectional.circular(
                                24.0),
                        )
                    ),
                    onPressed: (){
                      context.read<ProfileCubit>().doIntent(intent: EditProfileUserIntent());
                    }, child: Text(AppLocalizations.of(context)!.update)),


                  )

          ],
        ),
      ),
    );
  }
}
