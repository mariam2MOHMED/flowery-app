import 'package:flowerecommeric/core/l10n/app_localizations.dart';
import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flutter/material.dart';

class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Icon(Icons.translate_outlined,size: 20.0,
          color: AppColors.black,
          ),
          const SizedBox(width: 4.0,),
          Text(AppLocalizations.of(context)!.language,style:
          getMediumStyle(color: AppColors.black,fontSize: 16.0),),
          const Spacer(),
          Text(AppLocalizations.of(context)!.english,style:
          getMediumStyle(color: AppColors.pink,fontSize: 13.0),),
        ],
      ),
    );
  }
}
