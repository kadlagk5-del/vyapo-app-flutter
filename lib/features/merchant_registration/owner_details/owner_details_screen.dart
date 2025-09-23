import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';

class OwnerDetailsScreen extends StatelessWidget {
  const OwnerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            15.height,
            Text(
              AppStrings.ownerDetailsText,
              style: AppTextStyle.mediumNormalText.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.blackTextColor,
              ),
            ),
            20.height,
            CustomTextField(
              controller: firstNameController,
              hintText: AppStrings.firstNameHint,
              hintStyle: AppTextStyle.mediumHeader.copyWith(
                color: AppColors.hinttextcolor.withOpacity(0.4),
              ),
              fillColor: AppColors.peachBackground,
              borderRadius: 5,
              decoration: const InputDecoration(),
            ),
            20.height,
            CustomTextField(
              controller: lastNameController,
              hintText: AppStrings.lastNameHint,
              hintStyle: AppTextStyle.mediumHeader.copyWith(
                color: AppColors.hinttextcolor.withOpacity(0.4),
              ),
              fillColor: AppColors.peachBackground,
              borderRadius: 5,
              decoration: const InputDecoration(),
            ),
            20.height,
            CustomTextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              hintText: AppStrings.enterPhoneNumberText,
              hintStyle: AppTextStyle.mediumHeader.copyWith(
                color: AppColors.hinttextcolor.withOpacity(0.4),
              ),
              fillColor: AppColors.peachBackground,
              borderRadius: 5,
              decoration: const InputDecoration(),
            ),
            20.height,
            CustomTextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              hintText: AppStrings.emailText,
              hintStyle: AppTextStyle.mediumHeader.copyWith(
                color: AppColors.hinttextcolor.withOpacity(0.4),
              ),
              fillColor: AppColors.peachBackground,
              borderRadius: 5,
              decoration: const InputDecoration(),
            ),
            40.height,
            Text(
              AppStrings.genderText,
              style: AppTextStyle.mediumNormalText.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            30.height,
            Row(
              children: [
                Expanded(
                  child: PrimaryElevatedButton(
                    label: AppStrings.maleText,
                    onPressed: () {},
                    buttonColor: AppColors.otpInputBackgroundColor,
                    textColor: AppColors.black,
                    borderRadius: 5,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    fontSize: 16,
                  ),
                ),
                15.width,
                Expanded(
                  child: PrimaryElevatedButton(
                    label: AppStrings.femaleText,
                    onPressed: () {},
                    buttonColor: AppColors.otpInputBackgroundColor,
                    textColor: AppColors.black,
                    borderRadius: 5,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
