import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../../../utils/widgets/buttons/primary_elevated_button.dart';
import '../controller/otp_controller.dart';
import '../widget/custom_login_backgrout_widget.dart';
import '../widget/custom_otp_text_field.dart';
 
class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: GetBuilder<OtpController>(
        init: OtpController(),
        builder: (controller) {
          return CustomLoginBackground(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  60.height,
                  Text(AppStrings.loginText,
                      style: AppTextStyle.veryLargeHeader
                          .copyWith(fontSize: 50, color: AppColors.textColor)),
                  Text(AppStrings.goodToSeeText,
                      style: AppTextStyle.largeHeader.copyWith(
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w400)),
                  40.height,
                  Text(AppStrings.typeYourOtpText,
                      style: AppTextStyle.largeNormalText.copyWith(
                        color: AppColors.textColor,
                      )),
                  16.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) {
                      return GetBuilder<OtpController>(
                        id: OtpController.otpFieldKey,
                        builder: (controller) {
                          return OtpTextField(
                            controller: controller.textControllers[index],
                            focusNode: controller.focusNodes[index],
                            isInvalid:
                                controller.invalidIndexes.contains(index),
                            onChanged: (value) =>
                                controller.onChanged(value, index),
                          );
                        },
                      );
                    }),
                  ),
                  10.height,
                  GetBuilder<OtpController>(
                    id: OtpController.otpFieldKey,
                    builder: (controller) {
                      if (controller.invalidIndexes.isNotEmpty) {
                        return Text(AppStrings.errorMassageText,
                            style: AppTextStyle.mediumNormalText.copyWith(
                              color: AppColors.redSnackColor,
                            ));
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                  5.height,
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => controller.clearOtp(),
                      child: Text(AppStrings.resendOtpText,
                          style: AppTextStyle.largeHeader.copyWith(
                              color: AppColors.resendOtpTextColor,
                              fontWeight: FontWeight.w400)),
                    ),
                  ),
                  50.height,
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryElevatedButton(
                      label: AppStrings.nextText,
                      onPressed: () => context.push(AppRoutes.retailHome),
                      buttonColor: AppColors.buttonColor,
                      textColor: AppColors.textColor,
                      borderRadius: 12,
                      height: 61,
                      width: double.infinity,
                      fontSize: 18,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
 
 