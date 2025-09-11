import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../../../../utils/widgets/buttons/primary_elevated_button.dart';
import '../../../../utils/widgets/text_form_fields/custom_text_field.dart';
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
            borderRadius: BorderRadius.circular(10), // 👈 इथे बदल केला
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
                    borderRadius: BorderRadius.circular(10), // 👈 इथेही बदल कर
                    border: Border.all(
                      color: AppColors.buttonColor,
                      width: 1.5,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(10), // 👈 consistency साठी
                    child: Container(
                      height: 90,
                      decoration:
                          const BoxDecoration(color: AppColors.textFielBgColor),
                      child: CustomTextField(
                        fillColor: AppColors.textFielBgColor,
                        controller: controller.categoryTextController,
                        hintText: AppStrings.enterYourBusinessText,
                        hintStyle: AppTextStyle.largeNormalText.copyWith(
                          color: AppColors.grayColor,
                          fontSize: 14,
                        ),
                        onChanged: (value) {
                          controller.categoryInput = value;
                        },
                        borderRadius: 10,
                        decoration: const InputDecoration(),
                      ),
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
                          height: 45,
                          onPressed: () {
                            onSave(controller.categoryInput);
                            context.push(AppRoutes.selectStoreCategory);
                          },
                          buttonColor: AppColors.popupSaveBtnColor,
                          textColor: AppColors.black,
                          borderRadius:
                              10, // 👈 buttons ला पण match radius देऊ शकतोस
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          fontSize: 16,
                        ),
                      ),
                      15.width,
                      Expanded(
                        child: PrimaryElevatedButton(
                          height: 45,
                          label: AppStrings.cancelText,
                          onPressed: () {
                            context.pop();
                          },
                          buttonColor: AppColors.popupCancelBtnColor,
                          textColor: AppColors.white,
                          borderRadius: 10,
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
