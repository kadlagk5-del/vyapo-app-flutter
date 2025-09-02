import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(
              flex: 1,
            ),
            Image.asset(
              AppImages.check1Icon,
              fit: BoxFit.contain,
              width: double.infinity,
              height: 250,
            ),
            8.height,
            Text(
              AppStrings.thankyou,
              style: AppTextStyle.veryLargeHeader
                  .copyWith(fontSize: 36, color: AppColors.nextBtnColor),
            ),
            20.height,
            Text(
                textAlign: TextAlign.center,
                AppStrings.thankyoubig,
                style: AppTextStyle.smallHeader.copyWith(fontSize: 15)),
            10.height,
            Text(AppStrings.contactUs,
                style: AppTextStyle.smallHeader
                    .copyWith(fontSize: 15, color: AppColors.nextBtnColor)),
            const Spacer(
              flex: 1,
            ),
            SizedBox(
              width: double.infinity,
              child: PrimaryElevatedButton(
                buttonColor: AppColors.darkOrangeColor,
                textColor: AppColors.blackTextColor,
                label: AppStrings.done,
                textStyle: AppTextStyle.regularTextStyle.copyWith(
                  fontSize: MediaQuery.of(context).size.width * 0.04,
                  color: AppColors.blackColor,
                ),
                onPressed: () {
                  context.push(AppRoutes.retailHomeScreen);
                },
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(vertical: 16),
                fontSize: 18,
              ),
            ),
            const Spacer(
              flex: 1,
            ),
          ],
        ),
      ),
    );
  }
}
