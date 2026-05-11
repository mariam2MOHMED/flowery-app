import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flutter/material.dart';

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({super.key,
    this.widget, required this.title, required this.onTap});
final Widget? widget;
final String title;
 final  void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0,right: 16.0,bottom: 10.0),
        child: Row(
          children: [
        ?widget,
      const SizedBox(width: 6.0,),
      Text(title,style: getMediumStyle(color: AppColors.black,
      fontSize: 16.0),),
           const Spacer(),
            Icon(Icons.arrow_forward_ios_rounded,size: 18.0,
            color: AppColors.gray,
            )
          ],
        ),
      ),
    );
  }
}
