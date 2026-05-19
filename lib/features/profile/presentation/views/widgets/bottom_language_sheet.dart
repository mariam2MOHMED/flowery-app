import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flutter/cupertino.dart';

class BottomLanguageSheet extends StatelessWidget {
  const BottomLanguageSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(32.0),
          topEnd: Radius.circular(32.0),
        ),

      ),
      child: Column(
        children: [
Container(
  width: 80.0,
height: 4,
  alignment: AlignmentDirectional.center,
  decoration: BoxDecoration(
    color: AppColors.gray,
  ),
),

        ],
      ),
    );
  }
}
