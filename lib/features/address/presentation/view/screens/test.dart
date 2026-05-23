import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/features/address/presentation/view_model/address/address_cubit.dart';
import 'package:flowerecommeric/features/address/presentation/view_model/address/address_intent.dart';
import 'package:flowerecommeric/features/address/presentation/view_model/address/address_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(create: (_)=>getIt<AddressCubit>()..doIntent(GetAllGovernoratesIntent())..doIntent(GetAllStatesIntent('1')),
      child: BlocBuilder<AddressCubit,AddressStates>(builder: (context,state){
        final governorates=state.states.data ??[];
        return ListView.separated(itemBuilder: (context,index){
          return ListTile(title: Text(governorates[index].cityNameAr),);
        }, 
            separatorBuilder: (context,index){
          return SizedBox(height: 12,);
            }, itemCount: governorates.length);
      }),
      ),
    );
  }
}
