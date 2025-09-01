import 'package:get/get.dart';

class StoreCategoryController extends GetxController {
  List<String> selectedCategories = [];
  final int maxSelections = 3;
  String toggelkay = "toggelkay";

  void toggleCategory(String category) {
    final value = category.trim();
    if (value.isEmpty) return;

    if (selectedCategories.contains(value)) {
      selectedCategories.remove(value);
    } else if (selectedCategories.length < maxSelections) {
      selectedCategories.add(value);
    }
    update([toggelkay]);
  }

  bool isCategorySelected(String category) {
    return selectedCategories.contains(category.trim());
  }

  bool canSelectMore() {
    return selectedCategories.length < maxSelections;
  }
}
