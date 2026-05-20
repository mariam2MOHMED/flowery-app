import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AboutSectionWidget extends StatelessWidget {
  const AboutSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: ( context) =>getIt<ProfileCubit>()..doIntent(intent: GetAboutUsSectionIntent('en')),
      child: Scaffold(
        body:BlocBuilder<ProfileCubit,ProfileState>(
            builder: (context,state){
      return   ListView.builder(itemBuilder: (context,index){
            return Text(state.aboutUsStateStatus.data![index].title.toString());
          });
            }
        ) ,
      ),
    );
  }
}
