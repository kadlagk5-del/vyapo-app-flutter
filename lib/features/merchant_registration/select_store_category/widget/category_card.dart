import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/Controller/store_category_controller.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class CategoryItem {
  final String title;
  final String imagePath;
  final Color? backgroundColor;

  const CategoryItem({
    required this.title,
    required this.imagePath,
    this.backgroundColor,
  });
}

class InfoBox extends StatelessWidget {
  const InfoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.lightButtonColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          8.width,
          Text(AppStrings.youCanSelectMax,
              style: AppTextStyle.largeNormalText.copyWith(fontSize: 18)),
        ],
      ),
    );
  }
}

class CategoryCardItem extends StatelessWidget {
  final CategoryItem category;
  final bool isSelected;
  final bool canSelect;
  final VoidCallback onTap;

  const CategoryCardItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.canSelect,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool showTopRight =
        category.title == 'Men' || category.title == 'Fabrics';

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.black : AppColors.transparent,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(category.imagePath),
                    fit: BoxFit.fill,
                    colorFilter: canSelect
                        ? null
                        : ColorFilter.mode(
                            AppColors.black.withOpacity(0.3),
                            BlendMode.darken,
                          ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.transparent,
                      AppColors.black.withOpacity(0.4),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: showTopRight ? 15 : null,
                right: showTopRight ? 15 : null,
                bottom: showTopRight ? null : 15,
                left: showTopRight ? null : 25,
                child: Text(
                  category.title,
                  style: AppTextStyle.largeNormalText.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
              ),
              if (isSelected)
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomCategoryInput extends StatelessWidget {
  final StoreCategoryController controller;

  const CustomCategoryInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.ifNoneOfAbove,
            style: AppTextStyle.largeNormalText
                .copyWith(color: AppColors.iconColor),
          ),
          12.height,
          SizedBox(
            width: double.infinity,
            child: PrimaryElevatedButton(
              buttonColor: AppColors.lightBrownColor,
              textColor: AppColors.iconColor,
              label: AppStrings.addToExText,
              onPressed: () => _openAddCategoryDialog(context),
              borderRadius: 8,
              padding: const EdgeInsets.symmetric(vertical: 16),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  void _openAddCategoryDialog(BuildContext context) {
    final textCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: AppColors.popupBgColor.withOpacity(0.9),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.storeCat,
                  style: AppTextStyle.largeHeader.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black),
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
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Container(
                      height: 90,
                      decoration:
                          BoxDecoration(color: AppColors.textFielBgColor),
                      child: TextField(
                        controller: textCtrl,
                        decoration: InputDecoration(
                          hintText: AppStrings.enterYourStore,
                          hintStyle: AppTextStyle.largeNormalText.copyWith(
                            color: AppColors.grayColor,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(16),
                          fillColor: AppColors.textFielBgColor,
                          filled: true,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: PrimaryElevatedButton(
                            buttonColor: AppColors.nextBtnColor,
                            textColor: AppColors.redColor,
                            label: AppStrings.saveText,
                            borderRadius: 10,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            fontSize: 16,
                            onPressed: () {
                              final value = textCtrl.text.trim();
                              if (value.isEmpty) {
                                return;
                              }
                               context.push(AppRoutes.ownerDetailsScreen);
                              if (!controller.canSelectMore() &&
                                  !controller.isCategorySelected(value)) {
                                return;
                              }
                              controller.toggleCategory(value);
                              Navigator.of(ctx).pop();
                            },
                          ),
                        ),
                      ),
                      15.width,
                      Expanded(
                        child: SizedBox(
                          height: 45,
                          child: PrimaryElevatedButton(
                            buttonColor: AppColors.faintyellowColor,
                            textColor: AppColors.white,
                            label: AppStrings.cancelText,
                            borderRadius: 10,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            fontSize: 16,
                            onPressed: () {
                              Navigator.of(ctx).pop();
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
