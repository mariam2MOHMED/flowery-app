import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserProfilePhotoSection extends StatelessWidget {
  const UserProfilePhotoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit,ProfileState>(
      buildWhen: (previous,current)=>previous.userProfileStateStatus !=current.userProfileStateStatus
        || previous.uploadPhotoStateStatus !=current.uploadPhotoStateStatus ,
      builder: (context,state) {
        final userStatus = state.userProfileStateStatus;
final uploadStatus=state.uploadPhotoStateStatus;
        if (userStatus.isLoading || uploadStatus.isLoading) {
          return CircleAvatar(
            radius: 60.0,
            backgroundColor: Colors.grey[300],
            child: const CupertinoActivityIndicator(),
          );
        }
        final user = userStatus.data;
        if (user == null || user.photo.isEmpty) {
          return CircleAvatar(
            radius: 60,
            backgroundColor: Colors.grey[200],
            child: const Icon(Icons.person, size: 60, color: Colors.grey),
          );
        }
        return Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            CircleAvatar(
              radius: 60.0,
        backgroundImage: NetworkImage(user.photo),
            ),
            GestureDetector(
              onTap: (){
                context.read<ProfileCubit>().doIntent(intent: UploadPhotoIntent());
              },
              child: Container(
                width: 28.0,
                height: 28.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.circular(6.0),
                  color: AppColors.lightPink
                ),
                child: Icon(CupertinoIcons.camera,
                  color: AppColors.black,size: 16.0,),
              ),
            )
          ],
        );
      }
    );
  }
}
