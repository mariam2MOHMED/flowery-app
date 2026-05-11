import 'package:flowerecommeric/core/l10n/app_localizations.dart';
import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/assets_constants.dart';

class ProfileSectionHeader extends StatelessWidget {
  const ProfileSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          SvgPicture.asset(AssetsManager.flowery,width: 24.0,height: 24.0,fit: BoxFit.cover,),
          Text(AppLocalizations.of(context)!.flowery,
          style: getMediumStyle(color: AppColors.pink,fontSize: 20.0),

          ),
         const Spacer(),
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
          )

        ],
      ),
    );
  }
}
