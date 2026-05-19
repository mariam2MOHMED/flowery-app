import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_manager.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flutter/material.dart';

class LanguageItem extends StatefulWidget {
  const LanguageItem({super.key,
    required this.title,
    required this.value,
   });
final String title;final String value;
  @override
  State<LanguageItem> createState() => _LanguageItemState();
}

class _LanguageItemState extends State<LanguageItem> {
  @override
  Widget build(BuildContext context) {
    bool isSelected=false;
    return GestureDetector(
      onTap: (){
        isSelected=!isSelected;
        setState(() {

        });
      },
      child: Container(
        padding: EdgeInsetsDirectional.all(16),

        decoration: BoxDecoration(
          borderRadius: BorderRadiusDirectional.circular(8.0),
      border: Border.all(
        color: AppColors.lightGray,
      width: 2.0
      ),
      color: AppColors.white
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.title,style: getBoldStyle(color: AppColors.black,
                fontSize:FontSize.s16 ),),
            const Spacer(),
            Container(
              width: 24.0,
              padding: EdgeInsetsDirectional.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.pink,width: 2.5
                )
              ),
              child: isSelected==true?Container(
                width: 16.0,height: 16.0,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pink
                ),
              ):SizedBox.shrink(),
            )
          ],
        ),
      ),
    );
  }
}
