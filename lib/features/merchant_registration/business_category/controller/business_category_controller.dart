import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import '../widget/business_category_dialog_widget.dart';

class BusinessCategoryController extends GetxController {
  final List<Map<String, dynamic>> categories = [
    {
      "title": "Clothing & textiles",
      "imagePath": AppImages.clothingBgImage,
      "titleBgColor": AppColors.nextBtnColor
    },
    {
      "title": "Handloom",
      "imagePath": AppImages.handloomBgImage,
      "titleBgColor": AppColors.blackTextColor
    },
    {
      "title": "Footwear",
      "imagePath": AppImages.footwearBgImage,
      "titleBgColor": AppColors.retailerTextColor
    },
    {
      "title": "Fabrics",
      "imagePath": AppImages.fabricBgImage,
      "titleBgColor": AppColors.redColor
    },
    {
      "title": "Bags",
      "imagePath": AppImages.bagsBgImage,
      "titleBgColor": AppColors.yellowColor
    },
  ];

  final TextEditingController categoryTextController = TextEditingController();
  String categoryInput = '';
  String selectedCategory = '';

  void showBusinessCategoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return BusinessCategoryDialog(
          onSave: (String categoryName) {},
        );
      },
    );
  }

  void selectPredefinedCategory(String categoryTitle) {
    selectedCategory = categoryTitle;
    update();

    print('Predefined category selected: $categoryTitle');
  }

  @override
  void onClose() {
    categoryTextController.dispose();
    super.onClose();
  }
}
