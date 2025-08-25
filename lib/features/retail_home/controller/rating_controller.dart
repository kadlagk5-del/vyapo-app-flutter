
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class RetailHomeController extends GetxController {
  List<String> categories = ["All", "Clothing", "Bags", "Fashion Accessories"];
   final bannerList = ["Banner 1", "Banner 2", "Banner 3"];
  int selectedCategory = 0;

  void changeCategory(int index) {
    selectedCategory = index;
    update(['categories']);
  }
}
