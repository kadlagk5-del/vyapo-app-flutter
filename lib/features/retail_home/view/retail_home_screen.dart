import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/retail/controller/slider_controller.dart';
import 'package:vyapo_app/features/retail_home/controller/rating_controller.dart';

import 'package:vyapo_app/features/retail_home/widgets/custom_appbar_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/widgets/custom_drawar_widget.dart';
import '../../../utils/widgets/bottom_navigation_widget.dart';

class RetailHomeScreen extends StatelessWidget {
  const RetailHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.find<RetailHomeController>();
    final sliderController = Get.find<SliderController>();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      drawer: DrawerWidget(),
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(),
      ),
      bottomNavigationBar: const BottomNavigationWidget(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategories(categoryController),
            _buildBannerSlider(sliderController),
            _buildRecentlyViewed(),
            _buildStoresNearby(),
            _buildDiscountSection(),
            _buildProductGrid(),
          ],
        ),
      ),
    );
  }

  /// ----------------- PRIVATE WIDGETS -----------------

  /// 🔹 Top Categories Tabs
  Widget _buildCategories(RetailHomeController controller) {
    return GetBuilder<RetailHomeController>(
      id: 'categories',
      builder: (_) {
        return SizedBox(
          height: 50,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemBuilder: (context, index) {
              final isSelected = controller.selectedCategory == index;
              return GestureDetector(
                onTap: () => controller.changeCategory(index),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.yellowColor
                        : AppColors.bottomBgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    controller.categories[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemCount: controller.categories.length,
          ),
        );
      },
    );
  }

  /// 🔹 Banner Slider
  Widget _buildBannerSlider(SliderController controller) {
    final banners = [
      "assets/images/banner1.png",
      "assets/images/banner2.png",
      "assets/images/banner3.png"
    ];

    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            onPageChanged: (i) => controller.changeIndex(i),
            itemCount: banners.length,
            itemBuilder: (_, i) => Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade200,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  banners[i],
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),
        ),
        GetBuilder<SliderController>(
          id: SliderController.indicatorKey,
          builder: (_) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              banners.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: controller.selectedIndex == i ? 25 : 8,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: controller.selectedIndex == i
                      ? Colors.orange
                      : Colors.grey,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 🔹 Recently Viewed
  Widget _buildRecentlyViewed() {
    final items = List.generate(6, (i) => Icons.shopping_bag);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader("Recently viewed"),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: items.length,
            itemBuilder: (_, i) => Container(
              margin: const EdgeInsets.only(right: 10),
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.orange, width: 2),
                color: Colors.white,
              ),
              child: Icon(items[i], color: Colors.orange),
            ),
          ),
        ),
      ],
    );
  }

  /// 🔹 Stores Nearby
  Widget _buildStoresNearby() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader("Stores NearBy"),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: 4,
            itemBuilder: (_, i) => Container(
              width: 180,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(12)),
                      color: Colors.grey.shade300,
                    ),
                    child: const Center(
                        child: Icon(Icons.store, size: 50, color: Colors.orange)),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Empire Menswear",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("All Type",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: const Size(80, 30),
                      ),
                      child: const Text("View"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 🔹 Discount Section
  Widget _buildDiscountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader("Get up to 40% OFF"),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: 3,
            itemBuilder: (_, i) => Container(
              width: 250,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.orange.shade100,
              ),
              child: const Center(
                child: Text(
                  "Discount Banner",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 🔹 Product Grid
  Widget _buildProductGrid() {
    return GridView.builder(
      itemCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.72,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (_, i) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  color: Colors.grey.shade200,
                ),
                child: const Center(
                    child: Icon(Icons.image, size: 80, color: Colors.orange)),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Cotton Solid Slim Fit Casual Shirt",
                  maxLines: 2,
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text("₹ 499",
                  style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 14)),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.red),
                onPressed: () {},
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 🔹 Section Header
  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text("See All",
              style: TextStyle(color: Colors.orange.shade700, fontSize: 14)),
        ],
      ),
    );
  }
}
