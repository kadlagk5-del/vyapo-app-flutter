import 'package:flutter/material.dart';
import 'package:vyapo_app/features/login/widget/custom_login_backgrout_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                  style: AppTextStyle.veryLargeHeader.copyWith(
                    fontSize: 48,
                  ),
                ),
                Text(
                  AppStrings.goodToSeeYou,
                  style: AppTextStyle.largeHeader.copyWith(fontSize: 19),
                ),
                100.height,
                const Text(
                  AppStrings.enterEmail,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  
                    color: AppColors.black,
                  ),
                ),
                8.height,
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: AppStrings.enterYourEmail,
                    hintStyle: const TextStyle(
                      color: AppColors.customBrown,
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: AppColors.textFormFieldColor,
                    border: _inputBorder(),
                    enabledBorder: _inputBorder(),
                    focusedBorder: _inputBorder(focused: true),
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
                100.height,
                SizedBox(
                  width: double.infinity,
                  child: PrimaryElevatedButton(
                    buttonColor: AppColors.darkOrangeColor,
                    textColor: AppColors.blackColor,
                    label: AppStrings.next,
                    onPressed: () {},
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

  OutlineInputBorder _inputBorder({bool focused = false}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: focused
          ? const BorderSide(color: AppColors.beer, width: 2)
          : BorderSide.none,
    );
  }
}
