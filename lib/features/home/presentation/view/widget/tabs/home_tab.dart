import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/core/l10n/app_localizations.dart';
import 'package:flowerecommeric/core/route_manage/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../view_model/home/home_cubit.dart';
import '../../../view_model/home/home_intent.dart';
import '../../../view_model/home/home_state.dart';
import '../address_section.dart' show AddressSection;
import '../best_seller_list.dart';
import '../categories_list.dart';
import '../occassion_list.dart';
import '../search_header.dart';
import '../title_header.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: BlocProvider(
          create: (_) =>
              getIt<HomeCubit>()..doIntent(intent: const GetHomeData()),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 50.0),
                const SearchHeader(),
                const SizedBox(height: 16.0),
                const AddressSection(),
                const SizedBox(height: 17.0),
                TitleHeader(
                  title: AppLocalizations.of(context)!.categories,
                  onTap: () {},
                ),
                const SizedBox(height: 16.0),
                const CategoriesList(),
                const SizedBox(height: 24.0),
                BlocBuilder<HomeCubit,HomeState>(
                builder: (context,state)=> TitleHeader(
                    title: AppLocalizations.of(context)!.bestSeller,
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.bestSeller,
                        arguments:state.homeStatus.data!.bestSeller,
                      );


                    },
                  ),
                ),
                const SizedBox(height: 16.0),
                const BestSellerList(),
                const SizedBox(height: 24.0),
                TitleHeader(
                  title: AppLocalizations.of(context)!.occasion,
                  onTap: () {},
                ),
                const SizedBox(height: 16.0),

                const OccassionList(),
              ],
            ),
          ),
        ),

    );
  }
}
