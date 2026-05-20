import 'package:flowerecommeric/core/di/di.dart';
import 'package:flowerecommeric/core/route_manage/app_routes.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_cubit.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/profile/profile_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/views/screens/edit_profile_screen.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/about_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/presentation/screens/forget_password/forgget_password_screen.dart';
import '../../features/auth/presentation/screens/login/login_screen.dart';
import '../../features/auth/presentation/screens/register/signup_screen.dart';
import '../../features/home/domain/entity/product_entity.dart';
import '../../features/home/presentation/view/screens/best_seller_screen.dart';
import '../../features/home/presentation/view/screens/home_screen.dart';
import '../../features/profile/presentation/views/screens/change_password_screen.dart';
import '../l10n/app_localizations.dart';


abstract class Routes{
  static Route onGenerate(RouteSettings setting){
    final url=Uri.parse(setting.name ??'/');
    switch(url.path){
      case AppRoutes.signup:
        return MaterialPageRoute(builder: (context )=>
        const SignupScreen());
      case AppRoutes.aboutUs:
        return MaterialPageRoute(builder: (context )=>
        const AboutSectionWidget());
      case AppRoutes.editProfile:
        return MaterialPageRoute(
          builder: (_) =>  const EditProfileScreen(),

        );
      case AppRoutes.changePassword:
        return MaterialPageRoute(builder: (context )=>
        const ChangePasswordScreen());
      case AppRoutes.bestSeller:
        final bestSellers=setting.arguments as List<ProductEntity>? ??[];
        return MaterialPageRoute(builder: (context )=>
         BestSellerScreen(
          bestSeller: bestSellers,
        ));
      case AppRoutes.home:
        return MaterialPageRoute(builder: (context )=>
        const HomeScreen());
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(builder: (context )=>
        const ForggetPasswordScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (context )=>
        const LoginScreen());
      default:
        return MaterialPageRoute(builder: (context )=>Scaffold(
          body: Center(
            child: Column(
              children: [
                Text(AppLocalizations.of(context)!.noRouteFound)
              ],
            ),
          ),
        ));
    }
  }
}