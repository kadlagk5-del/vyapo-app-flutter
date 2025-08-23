import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/controller/otp_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../widget/custom_login_backgrout_widget.dart';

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
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    60.height,
                    Text(AppStrings.loginText,
                        style: AppTextStyle.veryLargeHeader.copyWith(
                            fontSize: 50, color: AppColors.blackTextColor)),
                    Text(AppStrings.goodToSeeText,
                        style: AppTextStyle.largeHeader.copyWith(
                            color: AppColors.blackTextColor,
                            fontWeight: FontWeight.w400)),
                    40.height,
                    Text(AppStrings.typeYourOtpText,
                        style: AppTextStyle.largeNormalText.copyWith(
                          color: AppColors.blackTextColor,
                        )),
                    16.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) {
                        return SizedBox(
                          width: 45,
                          height: 45,
                          child: GetBuilder<OtpController>(
                            id: OtpController.otpFieldKey,
                            builder: (controller) {
                              bool isFocused =
                                  controller.focusNodes[index].hasFocus;
                              return Container(
                                decoration: BoxDecoration(
                                  color: AppColors.otpInputBackgroundColor,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isFocused
                                        ? AppColors.nextBtnColor
                                        : AppColors.otpInputBackgroundColor,
                                    width: 2,
                                  ),
                                ),
                                child: TextField(
                                  controller: controller.textControllers[index],
                                  focusNode: controller.focusNodes[index],
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.number,
                                  maxLength: 1,
                                  obscureText: true,
                                  obscuringCharacter: '●',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.nextBtnColor,
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    counterText: '',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                  onChanged: (value) =>
                                      controller.onChanged(value, index),
                                ),
                              );
                            },
                          ),
                        );
                      }),
                    ),
                    20.height,
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          controller.clearOtp();
                        },
                        child: Text(AppStrings.resendOtpText,
                            style: AppTextStyle.largeHeader.copyWith(
                                color: AppColors.resendOtpTextColor,
                                fontWeight: FontWeight.w400)),
                      ),
                    ),
                    50.height,
                    Container(
                      width: double.infinity,
                      height: 50,
                      margin: const EdgeInsets.only(bottom: 40),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.nextBtnColor,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          AppStrings.nextText,
                          style: AppTextStyle.largeHeader.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
