import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class BottomNavigationController extends GetxController {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  String selectedItem = "Home";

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
