import 'package:flowerecommeric/core/extension/localialization_extensions.dart';
import 'package:flowerecommeric/core/route_manage/app_routes.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_intent.dart';
import 'package:flowerecommeric/features/profile/presentation/view_model/change_password/change_password_state.dart';
import 'package:flowerecommeric/features/profile/presentation/views/widgets/change_password_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../../../core/common_widget/snack_bar_widgets.dart';
import '../../../../../core/di/di.dart';
import '../../../../../core/l10n/app_localizations.dart';
import '../../../../../core/security/secure_screen_andriod.dart';
import '../../../../../core/security/secure_screen_ios.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../view_model/change_password/change_password_cubit.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen>
    with SecureScreenAndriod, SecureScreenIos {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangePasswordCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.white,
              leading: GestureDetector(
                onTap: () {
                  Navigator.pop(context, true);
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.txtBlack,
                  size: 20.0,
                ),
              ),
              title: Text(AppLocalizations.of(context)!.resetpassword),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  SizedBox(height: 40.0),
                  ChangePasswordForm(
                    currentPassword: context
                        .read<ChangePasswordCubit>()
                        .currentPassword,
                    newPassword: context
                        .read<ChangePasswordCubit>()
                        .newPassword,
                    confirmssword: context
                        .read<ChangePasswordCubit>()
                        .confirmnewPassword,
                  ),
                  SizedBox(height: 40.0),
                  BlocListener<ChangePasswordCubit, ChangePasswordState>(
                    listenWhen: (prev, curr) =>
                        prev.changePasswordStateStatus !=
                        curr.changePasswordStateStatus,
                    listener: (context, state) {
                      if (state.changePasswordStateStatus.isSuccess) {
                        SnackBarWidgets.showSuccessMessage(
                          message: AppLocalizations.of(
                            context,
                          )!.passwordChangeSuccessfuly,
                          context: context,
                        );
                        Navigator.of(context).pushNamed(AppRoutes.login);
                      }
                      if (state.changePasswordStateStatus.isFailure) {
                        SnackBarWidgets.showErrorMessage(
                          message:
                              state.changePasswordStateStatus.error!.message,
                          context: context,
                        );
                      }
                    },
                    child: BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
                      builder: (context, state) {
                        final bool isEnabled = state.isTypingPassword;
                        final isLoading =
                            state.changePasswordStateStatus.isLoading;
                        return ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                            backgroundColor: isEnabled
                                ? AppColors.pink
                                : Colors.grey,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            elevation: isEnabled ? 3 : 0,
                          ),
                          onPressed: isEnabled
                              ? () {
                                  context.read<ChangePasswordCubit>().doIntent(
                                    intent:
                                        const ChangePasswordSubmitFormIntent(),
                                  );
                                }
                              : null,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 500),
                            transitionBuilder:
                                (Widget child, Animation<double> animation) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: ScaleTransition(
                                      scale: animation,
                                      child: child,
                                    ),
                                  );
                                },
                            child: isLoading
                                ? SizedBox(
                                    key: ValueKey('isLoading'),
                                    height: 28.0,
                                    width: 28.0,
                                    child: Center(
                                      child: LoadingAnimationWidget.inkDrop(
                                        color: AppColors.white,
                                        size: 24.0,
                                      ),
                                    ),
                                  )
                                : Center(
                                    key: ValueKey('update'),

                                    child: Text(context.loc.update),
                                  ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
