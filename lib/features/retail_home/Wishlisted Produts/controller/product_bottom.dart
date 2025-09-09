import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ProductBottom extends GetxController {
  int _selectedIndex = 4;
  int get selectedIndex => _selectedIndex;

  String selectedItem = "Wishlist";

  static const String navIndexKey = "navIndexKey";
  static const String drawerKey = "drawerKey";

  void changeIndex(int index, BuildContext context) {
    _selectedIndex = index;
    update([navIndexKey]);
  }

  void updateSelectedItem(String item) {
    selectedItem = item;
    update([drawerKey]);
  }
}
