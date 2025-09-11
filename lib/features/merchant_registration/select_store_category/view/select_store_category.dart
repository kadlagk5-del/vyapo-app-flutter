import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/Controller/store_category_controller.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../widget/category_card.dart';

class StoreCategoryScreen extends StatelessWidget {
  final StoreCategoryController controller =
      Get.find<StoreCategoryController>();

  StoreCategoryScreen({super.key});

  final List<CategoryItem> categories = [
    const CategoryItem(title: AppStrings.men, imagePath: AppImages.manImage),
    const CategoryItem(title: AppStrings.kids, imagePath: AppImages.kidsImage),
    const CategoryItem(
        title: AppStrings.women, imagePath: AppImages.womenImage),
    const CategoryItem(
        title: AppStrings.handloom, imagePath: AppImages.handloomImage),
    const CategoryItem(
        title: AppStrings.fabrics, imagePath: AppImages.fabricImage),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
        
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                children: [
                  8.width,
                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(AppImages.backArrowIcon),
                        20.height,
                        Text(
                          AppStrings.selectYourBusinessText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.largeHeader.copyWith(
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const InfoBox(),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: GetBuilder<StoreCategoryController>(
                  id: controller.toggelkay,
                  builder: (ctrl) => GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected =
                          ctrl.isCategorySelected(category.title);
                      final canSelect = ctrl.canSelectMore() || isSelected;

                      return CategoryCardItem(
                        category: category,
                        isSelected: isSelected,
                        canSelect: canSelect,
                        onTap: () {
                          if (canSelect) {
                            ctrl.toggleCategory(category.title);
                          }
                        },
                      );
                    },
                  ),
                ),
              ),
            ),

            CustomCategoryInput(controller: controller),
          ],
        ),
      ),
    );
  }
}
