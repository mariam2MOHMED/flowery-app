import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_manager.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flutter/material.dart';

class LanguageItem extends StatelessWidget {
  const LanguageItem({super.key,
    required this.title,
    required this.value,
    required this.stateModel});
final String title;final String value;
final StateSetter stateModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(16),

      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.circular(8.0),
border: Border.all(
  color: AppColors.lightGray,
    width: 1.0
),
color: AppColors.white
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,style: getBoldStyle(color: AppColors.black,
              fontSize:FontSize.s16 ),),
          RadioGroup<String>(onChanged: onChanged, child: child)
        ],
      ),
    );
  }
}
