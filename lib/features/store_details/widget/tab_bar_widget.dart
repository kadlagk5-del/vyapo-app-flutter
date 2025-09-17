import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/store_details/widget/about_widget.dart';
import 'package:vyapo_app/features/store_details/widget/review_widget.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_strings/app_strings.dart';
import '../controller/store_details_controller.dart';

class TabBarWidget extends StatelessWidget {
  TabBarWidget({super.key});

  final StoreDetailsController controller = Get.find<StoreDetailsController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreDetailsController>(
      init: StoreDetailsController(),
      id: controller.tabbarId,
      builder: (controller) {
        return Column(
          children: [
            Container(
              height: 43,
              decoration:
                  const BoxDecoration(color: AppColors.tabbarBackgroundColor),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  controller.tabs.length,
                  (index) => InkWell(
                    onTap: () => controller.changeTab(index),
                    child: Text(
                      controller.tabs[index],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: controller.selectedIndex == index
                            ? AppColors.aboutTextColor
                            : AppColors.faintBlackColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            10.height,
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                children: [
                  AboutWidget(),
                  ReviewWidget(),
                  const Center(
                    child: Text(
                      AppStrings.productCommingSoonText,
                      
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
