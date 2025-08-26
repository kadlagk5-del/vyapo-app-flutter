import 'package:get/get_state_manager/get_state_manager.dart';

class RetailHomeController extends GetxController {
  List<String> categories = ["All", "Clothing", "Bags", "Fashion Accessories"];
  final bannerList = ["Banner 1", "Banner 2", "Banner 3"];
  int selectedCategory = 0;
  final Set<String> favoriteStores = {};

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
