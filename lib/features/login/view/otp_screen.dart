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
  const OtpScreen({super.key, this.phone});
  final String? phone;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: GetBuilder<OtpController>(
        init: OtpController()..phone = phone,
        builder: (controller) {
          return CustomLoginBackground(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.loginText,
                    style: AppTextStyle.veryLargeHeader.copyWith(
                      fontSize: screenWidth * 0.12,
                      color: AppColors.textColor,
                    ),
                  ),
                  Text(
                    AppStrings.goodToSeeText,
                    style: AppTextStyle.largeHeader.copyWith(
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w400,
                      fontSize: screenWidth * 0.048,
                    ),
                  ),
                  (screenHeight * 0.06).height,
                  Text(
                    AppStrings.typeYourOtpText,
                    style: AppTextStyle.regularTextStyle.copyWith(
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w400,
                      fontSize: screenWidth * 0.043,
                    ),
                  ),
                  (screenHeight * 0.014).height,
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
                  (screenHeight * 0.012).height,
                  GetBuilder<OtpController>(
                    id: OtpController.otpFieldKey,
                    builder: (controller) {
                      if (controller.invalidIndexes.isNotEmpty) {
                        return Text(
                          AppStrings.errorMassageText,
                          style: AppTextStyle.mediumNormalText.copyWith(
                            color: AppColors.redSnackColor,
                            fontSize: screenWidth * 0.038,
                          ),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                  (screenHeight * 0.003).height,
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: () => controller.clearOtp(),
                      child: Text(
                        AppStrings.resendOtpText,
                        style: AppTextStyle.regularTextStyle.copyWith(
                          fontSize: screenWidth * 0.04,
                          color: AppColors.resendOtpTextColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: screenHeight * 0.12),
                    child: SizedBox(
                      width: double.infinity,
                      child: PrimaryElevatedButton(
                        buttonColor: AppColors.darkOrangeColor,
                        textColor: AppColors.blackColor,
                        label: AppStrings.next,
                        textStyle: AppTextStyle.regularTextStyle.copyWith(
                          fontSize: MediaQuery.of(context).size.width * 0.04,
                          color: AppColors.blackColor,
                        ),
                        onPressed: () {
                          bool isValid = controller.validateAndProceed();
                          if (isValid) {
                            context.push(AppRoutes.groupScreen);
                          }
                          controller.validateAndProceed();
                        },
                        borderRadius: 12,
                        padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.02,
                        ),
                        fontSize: screenWidth * 0.046,
                      ),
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
