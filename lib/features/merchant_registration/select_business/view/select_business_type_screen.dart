import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/controller/business_type_controller.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/widget/business_card_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class SelectBusinessTypeScreen extends StatelessWidget {
  const SelectBusinessTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BusinessTypeController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 42, horizontal: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                20.width,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset(
                    AppImages.backArrowIcon,
                    height: 13,
                    width: 15,
                    color: AppColors.blackColor,
                  ),
                ),
                    20.height,
                    Text(
                      AppStrings.selectyourBusinessText,
                      style: AppTextStyle.largeHeader,
                    ),
                  ],
                ),
              ],
            ),
            10.height,
            Expanded(
              child: GetBuilder<BusinessTypeController>(
                 id: controller.businessList,
                builder: (controller) {
                  return ListView.builder(
                    itemCount: BusinessTypeController.businessTypes.length,
                    itemBuilder: (context, index) {
                      final businessType =
                          BusinessTypeController.businessTypes[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: BusinessCardWidget(
                          backgroundColor: businessType['backgroundColor'],
                          titleColor: businessType['titleColor'],
                          descriptionTextColor:
                              businessType['descriptionTextColor'],
                          imagePath: businessType['imagePath'],
                          title: businessType['title'],
                          description: businessType['description'],
                          isImageOnRight: index % 2 == 0,
                          onTap: () {
                            controller.selectBusinessType(index);
                            context.push(AppRoutes.selectBusinessCtegoryScreen);
                          },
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
    );
  }
}
