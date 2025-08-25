import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/splash/controller/splash_controller.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/themes/app_text_style.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SplashController splashController = Get.find<SplashController>();
    splashController.navigateToOnboarding(context);

    return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              50.height,
              Row(
                children: [
                  Text(
                    "1.",
                    style: AppTextStyle.largeHeader.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: 27,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}
