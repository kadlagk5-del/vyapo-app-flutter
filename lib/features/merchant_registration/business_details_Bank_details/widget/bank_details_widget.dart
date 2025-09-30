import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/controller/business_details_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';
import '../controller/bank_details_controller.dart';
import 'registration_details_card_widget.dart';

class BankDetailsWidget extends StatelessWidget {
  const BankDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final details = Get.find<BusinessDetailsController>();
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Card(
              color: AppColors.whiteColor,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.registrationDetailsText,
                        style: AppTextStyle.largeHeader),
                    15.height,
                    SizedBox(
                      height: 40,
                      child: CustomTextField(
                        fillColor: AppColors.peachBackground,
                        controller: details.gstin,
                        borderRadius: 5,
                        hintText: AppStrings.enterGSTPANNumberText,
                        hintStyle: AppTextStyle.mediumHeader.copyWith(
                          color: AppColors.hinttextcolor.withOpacity(0.4),
                        ),
                        decoration: const InputDecoration(),
                      ),
                    ),
                    15.height,
                    Expanded(
                      child: GetBuilder<BankDetailsController>(
                        init: BankDetailsController(),
                        builder: (controller) {
                          return ListView.builder(
                            itemCount: controller.documents.length,
                            itemBuilder: (context, index) {
                              final doc = controller.documents[index];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                child: DocumentUploadCard(
                                  title: doc["title"],
                                  subtitle: doc["subtitle"],
                                  supportedFormats: doc["formats"],
                                  maxSize: doc["maxSize"],
                                  isUploaded: doc["isUploaded"],
                                  uploadedImagePath: "",
                                  buttonColor: AppColors.buttonColor,
                                  cardColor: AppColors.peachBackground,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
