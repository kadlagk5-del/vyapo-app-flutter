import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../../../../utils/widgets/buttons/primary_elevated_button.dart';
import '../controller/business_category_controller.dart';

class BusinessCategoryDialog extends StatelessWidget {
  final Function(String) onSave;

  const BusinessCategoryDialog({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessCategoryController>(
      builder: (controller) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(2),
          ),
          backgroundColor: AppColors.popupBgColor.withOpacity(0.9),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.businessCategoryText,
                  style: AppTextStyle.largeHeader.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                20.height,
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: AppColors.buttonColor,
                      width: 1.5,
                    ),
                  ),
                  child: TextField(
                    controller: controller.categoryTextController,
                    onChanged: (value) {
                      controller.categoryInput = value;
                    },
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.textFielBgColor,
                      hintText: AppStrings.enterYourBusinessText,
                      hintStyle: AppTextStyle.largeNormalText.copyWith(
                        color: AppColors.grayColor,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.only(
                          top: 10, left: 15, bottom: 55, right: 15),
                    ),
                    style: AppTextStyle.largeNormalText.copyWith(
                      fontSize: 14,
                      color: AppColors.blackTextColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 65),
                  child: Row(
                    children: [
                      Expanded(
                        child: PrimaryElevatedButton(
                          label: AppStrings.saveText,
                          height: 40,
                          onPressed: () {
                            onSave(controller.categoryInput);
                            Get.back();
                          },
                          buttonColor: AppColors.popupSaveBtnColor,
                          textColor: AppColors.black,
                          borderRadius: 5,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          fontSize: 16,
                        ),
                      ),
                      15.width,
                      Expanded(
                        child: PrimaryElevatedButton(
                          height: 40,
                          label: AppStrings.cancelText,
                          onPressed: () {
                            Get.back();
                          },
                          buttonColor: AppColors.popupCancelBtnColor,
                          textColor: AppColors.white,
                          borderRadius: 8,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
