import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreDetailsController extends GetxController {
  String selectedValue = "All";
  final String productId = "products";

  final List<Map<String, dynamic>> products = [
    {
      "name": "Cotton Solid Slim Fit Casual shirt",
      "price": 499,
      "category": "Men",
      "image": "assets/images/blueseaimage.png",
    },
    {
      "name": "Cotton Solid Slim Fit Casual shirt",
      "price": 350,
      "category": "Men",
      "image": "assets/images/grey_tree.png.png",
    },
    {
      "name": "Cotton Solid Slim Fit Casual shirt",
      "price": 299,
      "category": "Women",
      "image": "assets/images/shirt.png",
    },
    {
      "name": "Cotton Solid Slim Fit Casual shirt",
      "price": 499,
      "category": "Men",
      "image": "assets/images/blueseaimage.png",
    },
    {
      "name": "Cotton Solid Slim Fit Casual shirt",
      "price": 350,
      "category": "Men",
      "image": "assets/images/grey_tree.png.png",
    },
    {
      "name": "Cotton Solid Slim Fit Casual shirt",
      "price": 299,
      "category": "Women",
      "image": "assets/images/shirt.png",
    },
  ];

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedValue == "All") return products;
    return products.where((p) => p["category"] == selectedValue).toList();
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
