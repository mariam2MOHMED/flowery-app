import 'package:flowerecommeric/core/l10n/app_localizations.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/validator/validator.dart';

class EditProfileSection extends StatelessWidget {
  const EditProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit,ProfileState>(
      builder: (context,state){
        final cubit=context.read<ProfileCubit>();
      return       Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  validator: (value)=>Validator.firstNameValidation(context, value),
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.firstName,
                    hintText:AppLocalizations.of(context)!.enterFirstName,
                  ),
controller: cubit.firstName,
                ),
              ),
              SizedBox(width: 16.0,),
              Expanded(
                child:
                TextFormField(
                  validator: (value)=>Validator.lastNameValidation(context, value),
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context)!.lastName,
                    hintText:AppLocalizations.of(context)!.enterLastName,
                  ),
                  controller:
                     cubit.lastName

                ),
              ),

            ],
          ),
          SizedBox(height: 16.0,),
          TextFormField(
            validator: (value)=>Validator.validateEmail(context, value),
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.email,
              hintText:AppLocalizations.of(context)!.enterLastName,
            ),
            controller:cubit.email
          ),
          SizedBox(height: 16.0,),
          TextFormField(
            validator: (value)=>Validator.validatePhoneNumber(context, value),
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.phone,
              hintText:AppLocalizations.of(context)!.enterPhoneNumber,
            ),
            controller:cubit.phone
            ),

        ],
      );
      },


    );
  }
}
