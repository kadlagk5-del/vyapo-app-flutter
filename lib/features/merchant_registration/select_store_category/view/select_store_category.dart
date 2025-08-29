import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/Controller/store_category_controller.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import '../widget/category_card.dart';

class StoreCategoryScreen extends StatelessWidget {
  final StoreCategoryController controller = Get.put(StoreCategoryController());
// find 
  StoreCategoryScreen({super.key});

  final List<CategoryItem> categories = [
    CategoryItem(
      title: 'Men',
      imagePath: AppImages.manImage,
      backgroundColor: const Color(0xFFF5E6D3),
    ),
    CategoryItem(
      title: 'Kids',
      imagePath: AppImages.kidsImage,
      backgroundColor: const Color(0xFFE8D5E8),
    ),
    CategoryItem(
      title: 'Women',
      imagePath: AppImages.womenImage,
      backgroundColor: const Color(0xFFFFE4E1),
    ),
    CategoryItem(
      title: 'Handloom',
      imagePath: AppImages.handloomImage,
      backgroundColor: const Color(0xFFE0E0E0),
    ),
    CategoryItem(
      title: 'Fabrics',
      imagePath: AppImages.fabricImage,
      backgroundColor: const Color(0xFFFFE0B2),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ////////////////////// Use AppColors 
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: InkWell(
          onTap: ()=> Get.back(),
          child: SvgPicture.asset(AppImages.backArrowIcon),
        )
       ,
        title: const Text(
          'Select Your Store Category Here',
          ////////////////////////////// use AppTextStyle
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          const InfoBox(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GetBuilder<StoreCategoryController>(
                builder: (ctrl) => GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.1,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = ctrl.isCategorySelected(category.title);
                    final canSelect = ctrl.canSelectMore() || isSelected;

                    return CategoryCard(
                      category: category,
                      isSelected: isSelected,
                      canSelect: canSelect,
                      onTap: () {
                        if (canSelect) {
                          ctrl.toggleCategory(category.title);
                        } else {
                          //////////////////////////// use ToasServise
                          Get.snackbar(
                            'Limit reached',
                            'You can select up to ${ctrl.maxSelections} categories.',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          // Custom Category Input
          CustomCategoryInput(controller: controller),
        ],
      ),
    );
  }
}
