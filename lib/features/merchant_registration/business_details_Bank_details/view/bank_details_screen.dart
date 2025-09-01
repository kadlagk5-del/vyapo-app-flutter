import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';

import '../controller/bank_details_controller.dart';
import '../widget/registration_details_card_widget.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(AppImages.backArrowIcon),
                PrimaryElevatedButton(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                  height: 20,
                  width: 44,
                  label: 'Skip',
                  onPressed: () {},
                  textColor: AppColors.buttonTextColor,
                  buttonColor: AppColors.lightButtonColor,
                ),
              ],
            ),
            10.height,
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "Business Details",
                style: AppTextStyle.veryLargeHeader
                    .copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            30.height,
            Expanded(
              child: Card(
                elevation: 5,
                color: AppColors.whiteColor,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.registrationDetailsText,
                          style: AppTextStyle.largeHeader),
                      15.height,
                      CustomTextField(
                        fillColor: AppColors.peachBackground,
                        controller: TextEditingController(),
                        hintText: AppStrings.enterGSTPANNumberText,
                        hintStyle: AppTextStyle.mediumHeader,
                        decoration: InputDecoration(),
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
      ),
    );
  }
}
