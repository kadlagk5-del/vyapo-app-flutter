import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:vyapo_app/features/retail_home/repo/category_repo.dart';
import 'package:vyapo_app/features/retail_home/repo/subcategory_repo.dart';
import 'package:vyapo_app/features/retail_home/models/category_model.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';

class RetailHomeController extends GetxController {
  List<String> categories = ["All"];
  final bannerList = ["Banner 1", "Banner 2", "Banner 3"];
  int selectedCategory = 0;
  String? selectedCategoryId;
  List<Datum> categoryData = [];
  List<String> subcategories = [];
  static const String subcategoriesId = 'subcategories';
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
    if (index == 0) {
      selectedCategoryId = null;
    } else {
      final dataIndex = index - 1;
      if (dataIndex >= 0 && dataIndex < categoryData.length) {
        selectedCategoryId = categoryData[dataIndex].id;
      } else {
        selectedCategoryId = null;
      }
    }
    update(['categories']);
    _loadSubcategories();
  }

  @override
  void onInit() {
    super.onInit();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final repo = CategoryRepository();
      final result = await repo.fetchCategories();
      if (result.isNotEmpty) {
        categoryData = result;
        categories = ["All", ...result.map((e) => e.categoryName ?? '').where((e) => e.isNotEmpty).toList()];
        // default to All
        selectedCategory = 0;
        selectedCategoryId = null;
        update(['categories']);
        await _loadSubcategories();
      }
    } catch (_) {
      // keep defaults on failure
    }
  }

  Future<void> _loadSubcategories() async {
    try {
      final subRepo = SubcategoryRepository();
      final list = await subRepo.fetchSubcategories(categoryId: selectedCategoryId);
      subcategories = list.map((e) => e.subCategoryName ?? '').where((e) => e.isNotEmpty).toList();
      update([subcategoriesId]);
    } catch (_) {
      subcategories = [];
      update([subcategoriesId]);
    }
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
