import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';

class LogoutDialogBoxWidget extends StatefulWidget {
  const LogoutDialogBoxWidget({super.key});

  static Future<void> show(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const LogoutDialogBoxWidget(),
    );
  }

  @override
  State<LogoutDialogBoxWidget> createState() => _LogoutDialogBoxWidgetState();
}

class _LogoutDialogBoxWidgetState extends State<LogoutDialogBoxWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.bounceOut));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), 
            child: AlertDialog(
              backgroundColor: AppColors.popUpColor.withOpacity(0.9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Padding(
                padding: const EdgeInsets.only(left: 7, right: 7),
                child: Row(
                  children: [
                    Shimmer.fromColors(
                      baseColor: AppColors.redColor,
                      highlightColor: AppColors.darkOrangeColor,
                      child: Text(
                        AppStrings.logout,
                        style: AppTextStyle.largeHeader.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blackColor,
                          fontFamily: AppTextStyle.fontFamily,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Shimmer.fromColors(
                      baseColor: AppColors.darkOrangeColor,
                      highlightColor: AppColors.redColor,
                      child: const Icon(
                        Icons.logout,
                        size: 26,
                      ),
                    ),
                  ],
                ),
              ),
              content: Padding(
                padding: const EdgeInsets.only(left: 5.0),
                child: Text(
                  AppStrings.logoutConfirmation,
                  style: AppTextStyle.largeNormalText.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackColor,
                    fontFamily: AppTextStyle.fontFamily,
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 4, bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Container(
                          height: 44,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.blackColor, width: 1),
                            color: AppColors.greyColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            splashColor: AppColors.blackColor.withOpacity(0.1),
                            onTap: () => context.pop(),
                            child: Center(
                              child: Text(
                                AppStrings.noText,
                                style: AppTextStyle.mediumNormalText.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackColor,
                                  fontFamily: AppTextStyle.fontFamily,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 44,
                          margin: const EdgeInsets.only(left: 8),
                          decoration: BoxDecoration(
                            color: AppColors.alertboxColor,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: AppColors.redColorDark, width: 1),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            splashColor: AppColors.redColor.withOpacity(0.2),
                            onTap: () {
                              context.pop();
                              context.push(AppRoutes.welcomeScreen);
                            },
                            child: Center(
                              child: Text(
                                AppStrings.yesText,
                                style: AppTextStyle.mediumNormalText.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.redColor,
                                  fontFamily: AppTextStyle.fontFamily,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
