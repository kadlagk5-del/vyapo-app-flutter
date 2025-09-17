import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/login/widget/custom_login_backgrout_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import '../../../utils/widgets/text_form_fields/custom_text_field.dart';
import '../controller/login_screen_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController controller = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomLoginBackground(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 3),
              Text(
                AppStrings.logintext,
                style: AppTextStyle.veryLargeHeader.copyWith(fontSize: 48),
              ),
              Text(
                AppStrings.goodToSeeYou,
                style: AppTextStyle.largeHeader
                    .copyWith(fontSize: 17, fontWeight: FontWeight.w400),
              ),
              const Spacer(flex: 1),
              Text(
                AppStrings.enterEmail,
                style: AppTextStyle.regularTextStyle
                    .copyWith(fontSize: 17, fontWeight: FontWeight.w400),
              ),
              8.height,
              GetBuilder<LoginController>(
                builder: (ctrl) => CustomTextField(
                  controller: ctrl.emailController,
                  hintText: AppStrings.enterEmailOrMobile,
                  keyboardType: TextInputType.text,
                  onChanged: ctrl.onChanged,
                  errorText: ctrl.fieldError,
                  fillColor: AppColors.textFormFieldColor,
                  borderRadius: 10,
                  cursorColor: AppColors.customBrown,
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    fontSize: 14,
                    color: AppColors.customBrown,
                  ),
                  decoration: const InputDecoration(),
                ),
              ),
              12.height,
              GetBuilder<LoginController>(
                builder: (ctrl) {
                  if (!ctrl.isValidEmailEntered) return const SizedBox.shrink();
                  return CustomTextField(
                    controller: ctrl.passwordController,
                    hintText: AppStrings.passwordText,
                    obscureText: ctrl.isPasswordObscured,
                    onChanged: (_) {},
                    fillColor: AppColors.textFormFieldColor,
                    borderRadius: 10,
                    cursorColor: AppColors.customBrown,
                    hintStyle: AppTextStyle.mediumHeader.copyWith(
                      fontSize: 14,
                      color: AppColors.customBrown,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        ctrl.isPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: AppColors.customBrown,
                      ),
                      onPressed: ctrl.togglePasswordVisibility,
                    ),
                    decoration: const InputDecoration(),
                  );
                },
              ),
              const Spacer(flex: 2),
              SizedBox(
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
                    if (controller.validateAndProceed()) {
                      context.push(AppRoutes.otpScreen);
                    }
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
      ),
    );
  }
}
