import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/store_details/models/get_all_product_model.dart';
import 'package:vyapo_app/features/store_details/repository/product_repository.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class StoreDetailsController extends GetxController {
  String selectedValue = "All";
  final String productId = "products";

  final ProductRepository _repo = ProductRepository();
  List<ProductDatum> products = [];
  bool isLoading = false;
  String errorMessage = '';

  List<ProductDatum> get filteredProducts {
    // No category data provided from API model mapping yet; show all
    return products;
  }

  void changeCategory(String value) {
    selectedValue = value;
    update([productId]);
  }

  bool isAddressOpen = false;
  bool isContactOpen = false;
  var tabbarId = "tabBar";
  var addressId = 'address';
  var contactId = 'contact';

  void toggleAddress() {
    isAddressOpen = !isAddressOpen;
    update([addressId]);
  }

  void toggleContact() {
    isContactOpen = !isContactOpen;
    update([contactId]);
  }

  final PageController pageController = PageController();
  int selectedIndex = 0;

  final List<String> tabs = ["About", "Reviews", "Products"];

  @override
  void onInit() {
    super.onInit();
    // Ensure auth header is present
    final box = GetStorage();
    final token = (box.read(LocalStorageKeyStrings.authToken) ?? '').toString();
    if (token.isNotEmpty) {
      final service = getIt<NetworkService>();
      service.updateAuthToken(token);
    }
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      isLoading = true;
      errorMessage = '';
      update([productId]);
      final list = await _repo.fetchProducts();
      products = list;
    } catch (_) {
      errorMessage = 'Failed to load products';
    } finally {
      isLoading = false;
      update([productId]);
    }
  }

  void changeTab(int index) {
    selectedIndex = index;
    update([tabbarId]);
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void onPageChanged(int index) {
    selectedIndex = index;
    update([tabbarId]);
  }

  final List<List<dynamic>> reviews = [
    [
      "VT",
      "Vinod Textiles",
      "22 Jun. 2024",
      4,
      "Product is Nice But Prices Are Too high",
      [
        "assets/images/wash1.png",
        "assets/images/wash2.png",
        "assets/images/wash3.png",
        "assets/images/wash4.png",
        "assets/images/wash5.png",
      ],
    ],
    [
      "VT",
      "Arora Brothers",
      "10 Jul. 2024",
      5,
      "Excellent quality and service!",
      [
        "assets/images/wash1.png",
        "assets/images/wash2.png",
        "assets/images/wash3.png",
        "assets/images/wash4.png",
        "assets/images/wash5.png",
      ],
    ],
    [
      "VT",
      "Ravi Kumar",
      "01 Aug. 2024",
      3,
      "Good product but delivery was late.",
      [
        "assets/images/wash1.png",
        "assets/images/wash2.png",
        "assets/images/wash3.png",
        "assets/images/wash4.png",
        "assets/images/wash5.png",
      ],
    ],
  ];
}
