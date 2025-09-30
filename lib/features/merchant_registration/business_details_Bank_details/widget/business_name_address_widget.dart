import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/controller/business_details_controller.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/widget/registration_details_card_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';

class BusinessNameAddressWidget extends StatelessWidget {
  const BusinessNameAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<BusinessDetailsController>();
    return Card(
        color: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildSection(
                    AppStrings.businessNameText,
                    SizedBox(
                      height: 40,
                      child: CustomTextField(
                        borderRadius: 5,
                        fillColor: AppColors.peachBackground,
                        controller: ctrl.businessName,
                        hintText: AppStrings.dhoteeTextileLimitedText,
                        hintStyle: AppTextStyle.mediumHeader.copyWith(
                          color: AppColors.hinttextcolor.withOpacity(0.4),
                        ),
                        decoration: const InputDecoration(),
                      ),
                    ),
                  ),
                  24.height,
                  _buildSection(
                      AppStrings.businessAddressText, _buildAddressFields()),
                  24.height,
                  const DocumentUploadCard(
                    title: 'Store Picture',
                    subtitle: 'Upload Your Store Picture',
                    supportedFormats: '',
                    maxSize: '',
                  )
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyle.largeHeader),
        12.height,
        child,
      ],
    );
  }

  Widget _buildAddressFields() {
    final ctrl = Get.find<BusinessDetailsController>();
    return Column(
      children: [
        SizedBox(
          height: 40,
          child: CustomTextField(
            fillColor: AppColors.peachBackground,
            borderRadius: 5,
            controller: ctrl.addressLine1,
            hintText: AppStrings.addressLineOneText,
            hintStyle: AppTextStyle.mediumHeader.copyWith(
              color: AppColors.hinttextcolor.withOpacity(0.4),
            ),
            decoration: const InputDecoration(),
          ),
        ),
        14.height,
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: CustomTextField(
                  fillColor: AppColors.peachBackground,
                  controller: ctrl.addressLine2,
                  hintText: AppStrings.addressLineTwoText,
                  borderRadius: 5,
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  decoration: const InputDecoration(),
                ),
              ),
            ),
            12.width,
            Expanded(
              child: SizedBox(
                height: 40,
                child: CustomTextField(
                  borderRadius: 5,
                  fillColor: AppColors.peachBackground,
                  controller: ctrl.pincode,
                  hintText: AppStrings.pincodeText,
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  decoration: const InputDecoration(),
                ),
              ),
            ),
          ],
        ),
        14.height,
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: CustomTextField(
                  borderRadius: 5,
                  fillColor: AppColors.peachBackground,
                  controller: ctrl.state,
                  hintText: AppStrings.stateText,
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  decoration: const InputDecoration(),
                ),
              ),
            ),
            12.width,
            Expanded(
              child: SizedBox(
                height: 40,
                child: CustomTextField(
                  borderRadius: 5,
                  fillColor: AppColors.peachBackground,
                  controller: ctrl.country,
                  hintText: AppStrings.countryText,
                  hintStyle: AppTextStyle.mediumHeader.copyWith(
                    color: AppColors.hinttextcolor.withOpacity(0.4),
                  ),
                  decoration: const InputDecoration(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
