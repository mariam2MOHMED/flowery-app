import 'package:flowerecommeric/core/enum/gender.dart';
import 'package:flowerecommeric/core/l10n/app_localizations.dart';
import 'package:flowerecommeric/core/route_manage/app_routes.dart';
import 'package:flowerecommeric/core/theme/app_colors.dart';
import 'package:flowerecommeric/core/theme/font_style.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PasswordGenderSection extends StatelessWidget {
  const PasswordGenderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.email,
              hintText: AppLocalizations.of(context)!.enterLastName,
              suffixIcon: GestureDetector(

                  onTap: (){
Navigator.of(context).pushNamed(AppRoutes.changePassword);
                  },
                  child: Align(
                    alignment: AlignmentGeometry.centerEnd,
                child: Text(
                  AppLocalizations.of(context)!.change,
                  style: getMediumStyle(color: AppColors.pink),),
              ))
          ),
          obscureText: true,
          obscuringCharacter: '★',
          controller: TextEditingController(text: 'Mariam'),
        ),
        SizedBox(height: 16.0,),
        Row(
            children: [
              Text(
                AppLocalizations.of(context)!.gender,
                style: getBoldStyle(color: AppColors.black, fontSize: 16.0),
              ),
              const SizedBox(width: 32.0),
              BlocSelector<ProfileCubit, ProfileState, Gender>(
                selector: (state) {
                  final genderStr = state.userProfileStateStatus.data?.gender;
                  return genderStr != null
                      ? Gender.fromJson(genderStr)
                      : Gender.female; // default كـ Female زي الصورة
                },
                builder: (context, selectedGender) {
                  return Row(
                    children: [
                      // Female
                      _buildGenderOption(
                        context,
                        title: AppLocalizations.of(context)!.female ?? "Female",
                        gender: Gender.female,
                        selectedGender: selectedGender,
                      ),
                      const SizedBox(width: 32),
                      // Male
                      _buildGenderOption(
                        context,
                        title: AppLocalizations.of(context)!.male ?? "Male",
                        gender: Gender.male,
                        selectedGender: selectedGender,
                      ),
                    ],
                  );
                },
              ),
            ])
      ],
    );
  }
}
Widget _buildGenderOption(
    BuildContext context, {
      required String title,
      required Gender gender,
      required Gender selectedGender,
    }) {
  final isSelected = gender == selectedGender;

  return GestureDetector(
    onTap: () {
    },
    child: Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? AppColors.pink : Colors.grey,
              width: 2,
            ),
          ),
          child: isSelected
              ? Center(
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.pink,
              ),
            ),
          )
              : null,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: getMediumStyle(
            color: AppColors.black,
            fontSize: 16,
          ),
        ),
      ],
    ),
  );
}
