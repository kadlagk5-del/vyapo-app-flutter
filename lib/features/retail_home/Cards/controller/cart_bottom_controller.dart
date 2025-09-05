import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class CartBottomController extends GetxController {
  int _selectedIndex = 2;
  int get selectedIndex => _selectedIndex;

  String selectedItem = "Cart";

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
