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
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';
import '../controller/login_screen_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomLoginBackground(
        child: SafeArea(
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
                      .copyWith(fontSize: 19, fontWeight: FontWeight.w400),
                ),
                const Spacer(
                  flex: 1,
                ),
                Text(
                  AppStrings.enterEmail,
                  style: AppTextStyle.largeHeader
                      .copyWith(fontSize: 19, fontWeight: FontWeight.w400),
                ),
                8.height,
                GetBuilder<LoginController>(
                  builder: (ctrl) => TextField(
                    controller: ctrl.emailController,
                    keyboardType: TextInputType.text,
                    onChanged: ctrl.onChanged,
                    decoration: InputDecoration(
                      hintText: 'Enter email or mobile number',
                      hintStyle: AppTextStyle.smallHeader.copyWith(
                        fontSize: 14,
                        color: AppColors.customBrown,
                      ),
                      filled: true,
                      fillColor: AppColors.textFormFieldColor,
                      errorText: ctrl.fieldError,

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.textFormFieldColor,
                          width: 1.5,
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.nextBtnColor,
                          width: 2,
                        ),
                      ),

                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: AppColors.redColorDark,
                          width: 2,
                        ),
                      ),

                      // ✅ Focused + Error border
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: Colors.red,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 2),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryElevatedButton(
                    buttonColor: AppColors.darkOrangeColor,
                    textColor: AppColors.blackColor,
                    label: AppStrings.next,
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
      ),
    );
  }
}
