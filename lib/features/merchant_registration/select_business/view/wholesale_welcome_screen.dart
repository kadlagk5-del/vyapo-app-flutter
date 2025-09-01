import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../../../../utils/widgets/buttons/primary_elevated_button.dart';

class WholesaleWelcomeScreen extends StatelessWidget {
  const WholesaleWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Spacer(flex: 2),
            Image.asset(
              AppImages.wholesaleImage,
              fit: BoxFit.contain,
              width: double.infinity,
              height: 250,
            ),
            const Spacer(flex: 1),
            Text(
              AppStrings.vyapoText,
              style: AppTextStyle.regularTextStyle.copyWith(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: AppColors.buttonColor,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(flex: 1),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTextStyle.largeNormalText.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                children: [
                  const TextSpan(text: AppStrings.longText),
                  TextSpan(
                    text: AppStrings.wholesaleText,
                    style: AppTextStyle.largeNormalText
                        .copyWith(color: AppColors.nextBtnColor),
                  ),
                  const TextSpan(text: AppStrings.orderAndInventoryText),
                ],
              ),
            ),
            const Spacer(flex: 2),
            SizedBox(
              width: double.infinity,
              child: PrimaryElevatedButton(
                buttonColor: AppColors.darkOrangeColor,
                textColor: AppColors.blackColor,
                label: AppStrings.letsGetStarted,
                textStyle: AppTextStyle.regularTextStyle.copyWith(
                  fontSize: MediaQuery.of(context).size.width * 0.04,
                  color: AppColors.blackColor,
                ),
                onPressed: () {
                  context.push(AppRoutes.selectBusinessTypeScreen);
                },
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(vertical: 16),
                fontSize: 18,
              ),
            ),
            const Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
