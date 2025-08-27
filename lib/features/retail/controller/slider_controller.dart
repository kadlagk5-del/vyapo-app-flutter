import 'package:get/get.dart';

class SliderController extends GetxController {
  int selectedIndex = 0;
  static const String indicatorKey = 'slider_indicator';

  void changeIndex(int index) {
    selectedIndex = index;
    update([indicatorKey]);
  }
}
