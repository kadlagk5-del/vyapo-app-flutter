import 'package:get/get.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';

class BusinessTypeController extends GetxController {
  String selectedBusinessType = '';
  int selectedBusinessIndex = -1;

  String continueButton = "continue_button";
  String businessList = "business_list";
  static List<Map<String, dynamic>> businessTypes = [
    const {
      'title': 'Manufacturer',
      'description':
          'Select This Option If You Produce The Products like Fabric, Shirts, T shirts, Footwear, Furniture.',
      'backgroundColor': AppColors.manifacturerBgColor,
      'titleColor': AppColors.manifacturerTextColor,
      'descriptionTextColor': AppColors.textColor,
      'imagePath': AppImages.manifacturerImage,
    },
    {
      'title': 'Wholesaler',
      'description':
          'Select This Option If You Purchase The Products like Fabric, Shirts, T shirts, Footwear, Furniture.',
      'backgroundColor': AppColors.wholesalerBgColor,
      'titleColor': AppColors.whiteColor,
      'descriptionTextColor': AppColors.whiteColor,
      'imagePath': AppImages.wholesalerImage,
    },
    const {
      'title': 'Distributor',
      'description':
          'Select This Option If You Purchase The Products like Fabric, Shirts, T shirts, Footwear, Furniture.',
      'backgroundColor': AppColors.distributorBgColor,
      'titleColor': AppColors.distributortextColor,
      'descriptionTextColor': AppColors.whiteColor,
      'imagePath': AppImages.distributorImage,
    },
    const {
      'title': 'Retailer',
      'description':
          'Select This Option If You Purchase The Products like Fabric, Shirts, T shirts, Footwear, Furniture.',
      'backgroundColor': AppColors.whiteColor,
      'titleColor': AppColors.retailerTextColor,
      'descriptionTextColor': AppColors.textColor,
      'imagePath': AppImages.retailerImage,
    },
    const {
      'title': 'Online Reseller',
      'description':
          'Select This Option If You Purchase The Products like Fabric, Shirts, T shirts, Footwear, Furniture.',
      'backgroundColor': AppColors.onlineResellerColor,
      'titleColor': AppColors.wholesalerBgColor,
      'descriptionTextColor': AppColors.textColor,
      'imagePath': AppImages.onlineResellerImage,
    },
  ];

  void selectBusinessType(int index) {
    if (index >= 0 && index < businessTypes.length) {
      selectedBusinessIndex = index;
      selectedBusinessType = businessTypes[index]['title'];

      update([businessList, continueButton]);
    }
  }

  bool isSelected(int index) {
    return selectedBusinessIndex == index;
  }

  Map<String, dynamic>? getSelectedBusinessType() {
    if (selectedBusinessIndex != -1) {
      return businessTypes[selectedBusinessIndex];
    }
    return null;
  }

  void clearSelection() {
    selectedBusinessType = '';
    selectedBusinessIndex = -1;
    update(['business_list', 'continue_button']);
  }

  bool isValidSelection() {
    return selectedBusinessType.isNotEmpty && selectedBusinessIndex != -1;
  }
}
