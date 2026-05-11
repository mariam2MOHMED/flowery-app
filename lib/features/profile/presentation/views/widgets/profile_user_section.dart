import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flowerecommeric/features/profile/domain/entity/user_profile_entity.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../../core/constants/assets_constants.dart';
import '../../view_model/profile_cubit.dart';
import '../../view_model/profile_states.dart';

class ProfileUserSection extends StatelessWidget {
  const ProfileUserSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit,ProfileState>(
      builder: (BuildContext context, state) {
if(state.userProfileStateStatus.isInitial ||state.userProfileStateStatus.isLoading
    ||state.userProfileStateStatus.isFailure ){
  return SizedBox(
    width: 150,
    height: 150,
    child: LoadingAnimationWidget.inkDrop(color: AppColors.pink, size: 24.0),
  );
}
        final user = state.userProfileStateStatus.data??UserProfileData
          (id: '', firstName: '', lastName: '', email: '',
            gender: '', phone: '', photo: '', role: '', wishlist: [],
            addresses: [], createdAt: '', resetCodeVerified: false,
            passwordChangedAt: '');
  return Column(
    children: [
      CircleAvatar(
        radius: 50.0,
        backgroundImage:user.photo.isEmpty?AssetImage(''): NetworkImage(user.photo),
      ),
      const SizedBox(height: 8.0,),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(user.firstName,
        textAlign: TextAlign.center
        ,style:
          getBoldStyle(color: AppColors.black,fontSize: 18.0),),
          IconButton(onPressed: (){}, icon: SvgPicture.asset(AssetsManager.knife,
              width: 16,height: 16.0,fit: BoxFit.cover,))
        ],
      ),
      const SizedBox(height: 8.0,),
      Text(user.email,style:
      getMediumStyle(color: AppColors.gray,fontSize: 18.0),),
    ],
  );

      },

    );
  }
}




