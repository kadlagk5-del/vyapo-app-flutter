import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart'; 
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

import '../controller/business_category_controller.dart';
import '../widget/category_card_widget.dart';

class SelectBusinessCategoryScreen extends StatelessWidget {
  const SelectBusinessCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BusinessCategoryController controller =
        Get.find<BusinessCategoryController>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              children: [ 
                8.width,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(onDoubleTap: () {
                      context.pop();
                    }, child: SvgPicture.asset(AppImages.backArrowIcon)),
                    20.height,
                    Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      AppStrings.selectYourBusinessText,
                      style: AppTextStyle.largeHeader.copyWith(
                        fontSize: 18,
                      ),
                    ),
                  ],
                )
              ],
            ),
            30.height,
            Expanded(
              child: GetBuilder<BusinessCategoryController>(
                builder: (controller) {
                  return GridView.builder(
                    itemCount: controller.categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.3,
                    ),
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];
                      return CategoryCard(
                        titleBgColor: category["titleBgColor"],
                        title: category["title"]!,
                        onTap: () {},
                        svgPath: category["imagePath"]!,
                      );
                    },
                  );
                },
              ),
            ),
            10.height,
            Text(
              AppStrings.ifNoneOfAboveText,
              style: AppTextStyle.mediumNormalText.copyWith(),
            ),
            8.height,
            SizedBox(
                width: double.infinity,
                height: 60,
                child: PrimaryElevatedButton(
                    label: AppStrings.addToExText,
                    buttonColor: AppColors.lightBrownColor,
                    textColor: AppColors.iconColor,
                    borderRadius: 10,
                    fontSize: 14,
                    onPressed: () {
                      controller.showBusinessCategoryDialog(context);
                    }))
          ],
        ),
      ),
    );
  }
}
