import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';

class RetailHomeController extends GetxController {
  List<String> categories = ["All", "Clothing", "Bags", "Fashion Accessories","Electronics","Footwear"];
  final bannerList = ["Banner 1", "Banner 2", "Banner 3"];
  int selectedCategory = 0;
  final Set<String> favoriteStores = {};

  final List<Map<String, String>> discountItems = [
    {
      "image": AppImages.blacktreeImage,
      "name": AppStrings.discountText,
      "price": "₹ 499",
    },
    {
      "image": AppImages.cottonshirtImage,
      "name": AppStrings.discountText,
      "price": "₹ 350",
    },
    {
      "image": AppImages.greytreeImage,
      "name": AppStrings.discountText,
      "price": "₹ 299",
     
    },
  ];

  void changeCategory(int index) {
    selectedCategory = index;
    update(['categories']);
  }

  void toggleFavorite(String storeName) {
    if (favoriteStores.contains(storeName)) {
      favoriteStores.remove(storeName);
    } else {
      favoriteStores.add(storeName);
    }
    update([storeName]);
  }

  bool isFavorite(String storeName) {
    return favoriteStores.contains(storeName);
  }
}
