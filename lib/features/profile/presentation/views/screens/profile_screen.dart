import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/core/l10n/app_localizations.dart';
import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/language_section.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/profile_menu_item.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import 'package:flutter_bloc/flutter_bloc.dart';
import '../../view_model/profile/profile_cubit.dart';
import '../../view_model/profile/profile_intent.dart';
import '../widgets/profile_section_header.dart';
import '../widgets/profile_user_section.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileCubit cubit;

  bool isActive = false;

  @override
  void initState() {
    super.initState();

    cubit = getIt<ProfileCubit>()
      ..doIntent(
        intent: const GetProfileUserIntent(),
      );
  }
  Future<void> goToEditProfile() async {
   final result=await  Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: const EditProfileScreen(),
        ),
      ),
    );

    if (result == true && mounted) {
      cubit.doIntent(
        intent: const GetProfileUserIntent(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child:  Column(
        children: [
          SizedBox(height: 50.0,),
          ProfileSectionHeader(),
          ProfileUserSection(
            onPressed: goToEditProfile,
          ),
          SizedBox(height: 32.0,),
ProfileMenuItem(
widget: Icon(Icons.assignment_outlined,color: AppColors.black,size: 20,)
,title: AppLocalizations.of(context)!.myOrders, onTap: (){}),
          ProfileMenuItem(
              widget: Icon(Icons.location_on_outlined,size: 20,color: AppColors.black,)
              ,title: AppLocalizations.of(context)!.savedAddress, onTap: (){}),
          SizedBox(height: 10.0,),
          Divider(
            color: AppColors.midGray,
thickness: 1.3,

          ),
          SizedBox(height: 10.0,),
          ProfileMenuItem(
              widget: Switch(value:isActive,
                  activeThumbColor: AppColors.pink,
                  inactiveThumbColor: AppColors.gray,
                  onChanged: (value){
                isActive=value;
                setState(() {

                });
                  })
              ,title: AppLocalizations.of(context)!.notification, onTap: (){}),
          SizedBox(height: 10.0,),
          Divider(
            color: AppColors.midGray,
            thickness: 1.3,

          ),
          SizedBox(height: 10.0,),
          LanguageSection(),
          SizedBox(height: 11.0,),
          ProfileMenuItem(
              title: AppLocalizations.of(context)!.aboutUs, onTap: (){}),
          ProfileMenuItem(
          title: AppLocalizations.of(context)!.termsAndConditions, onTap: (){}),
          Divider(
            color: AppColors.midGray,
            thickness: 1.3,
height: 40,
          ),
        ],
      ),
    );
  }
}
