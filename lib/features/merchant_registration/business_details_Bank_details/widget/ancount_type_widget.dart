import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/controller/business_details_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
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
                DropdownButtonFormField2<String>(
                  isExpanded: true,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: AppColors.peachBackground,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: SvgPicture.asset(
                        AppImages.dropDownIcon,
                        height: 18,
                        width: 18,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  hint: Text(
                    AppStrings.selectaccountType,
                    style: AppTextStyle.mediumHeader
                        .copyWith(color: AppColors.hinttextcolor),
                  ),
                  items: controller.accountTypes.map((accountType) {
                    return DropdownMenuItem<String>(
                      value: accountType,
                      child: Text(
                        accountType,
                        style: AppTextStyle.mediumHeader.copyWith(
                            color: AppColors.hinttextcolor.withOpacity(0.4)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  value: controller.selectedAccountType,
                  onChanged: (String? newValue) {
                    controller.setSelectedAccountType(newValue);
                  },
                  style: AppTextStyle.mediumHeader.copyWith(
                    color: Colors.black,
                  ),
                  dropdownStyleData: DropdownStyleData(
                    decoration: BoxDecoration(
                      color: AppColors.peachBackground,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  iconStyleData: const IconStyleData(
                    icon: SizedBox.shrink(),
                  ),
                  menuItemStyleData: const MenuItemStyleData(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                  ),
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
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  fillColor: AppColors.peachBackground,
                  borderRadius: 5,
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
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  fillColor: AppColors.peachBackground,
                  borderRadius: 5,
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
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  fillColor: AppColors.peachBackground,
                  borderRadius: 5,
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
