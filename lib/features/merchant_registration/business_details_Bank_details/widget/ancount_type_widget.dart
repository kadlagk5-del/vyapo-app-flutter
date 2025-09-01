import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/controller/business_details_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';

class AncountTypeWidget extends StatelessWidget {
  const AncountTypeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessDetailsController>(
      builder: (controller) {
        return Card(
          elevation: 5,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.bankDetails,
                  style: AppTextStyle.largeHeader.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
                8.height,
                Text(
                  AppStrings.accountType,
                  style: AppTextStyle.mediumHeader.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                8.height,
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: AppColors.peachBackground,
                  ),
                  hint: Text(
                    AppStrings.selectaccountType,
                    style: AppTextStyle.mediumHeader
                        .copyWith(color: Colors.black54),
                  ),
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.orange,
                    size: 20,
                  ),
                  style:
                      AppTextStyle.mediumHeader.copyWith(color: Colors.black),
                  dropdownColor: AppColors.peachBackground,
                  items: controller.accountTypes.map((accountType) {
                    return DropdownMenuItem<String>(
                      value: accountType,
                      child: Text(
                        accountType,
                        style: AppTextStyle.mediumHeader
                            .copyWith(color: AppColors.black),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  value: controller.selectedAccountType,
                  onChanged: (String? newValue) {
                    controller.setSelectedAccountType(newValue);
                  },
                ),
                20.height,
                Text(AppStrings.accountNumber,
                    style: AppTextStyle.mediumHeader.copyWith(
                        fontWeight: FontWeight.w600, color: AppColors.black)),
                8.height,
                CustomTextField(
                  controller: controller.accountNumberController,
                  keyboardType: TextInputType.number,
                  hintText: AppStrings.enterYouraccountNumber,
                  hintStyle: AppTextStyle.mediumHeader
                      .copyWith(color: AppColors.black),
                  fillColor: AppColors.peachBackground,
                  decoration: const InputDecoration(),
                ),
                20.height,
                Text(AppStrings.accountName,
                    style: AppTextStyle.mediumHeader.copyWith(
                        fontWeight: FontWeight.w600, color: AppColors.black)),
                8.height,
                CustomTextField(
                  controller: controller.accountNameController,
                  hintText: AppStrings.enterYouraccountName,
                  hintStyle: AppTextStyle.mediumHeader
                      .copyWith(color: AppColors.black),
                  fillColor: AppColors.peachBackground,
                  decoration: const InputDecoration(),
                ),
                20.height,
                Text(AppStrings.ifscCode,
                    style: AppTextStyle.mediumHeader.copyWith(
                        fontWeight: FontWeight.w600, color: AppColors.black)),
                8.height,
                CustomTextField(
                  controller: controller.ifscController,
                  hintText: AppStrings.enterifscCode,
                  hintStyle: AppTextStyle.mediumHeader
                      .copyWith(color: AppColors.black),
                  fillColor: AppColors.peachBackground,
                  borderRadius: 12,
                  decoration: const InputDecoration(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
