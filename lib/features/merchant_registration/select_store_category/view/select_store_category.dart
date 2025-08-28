import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Controller
class StoreCategoryController extends GetxController {
  List<String> selectedCategories = [];
  final int maxSelections = 3;

  void toggleCategory(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else if (selectedCategories.length < maxSelections) {
      selectedCategories.add(category);
    }
    update();
  }

  bool isCategorySelected(String category) {
    return selectedCategories.contains(category);
  }

  bool canSelectMore() {
    return selectedCategories.length < maxSelections;
  }
}

// Category Model
class CategoryItem {
  final String title;
  final String imagePath;
  final Color? backgroundColor;

  CategoryItem({
    required this.title,
    required this.imagePath,
    this.backgroundColor,
  });
}

// Main Screen
class StoreCategoryScreen extends StatelessWidget {
  final StoreCategoryController controller = Get.put(StoreCategoryController());

  final List<CategoryItem> categories = [
    CategoryItem(
      title: 'Men',
      imagePath: 'assets/images/men.jpg',
      backgroundColor: const Color(0xFFF5E6D3),
    ),
    CategoryItem(
      title: 'Kids',
      imagePath: 'assets/images/kids.jpg',
      backgroundColor: const Color(0xFFE8D5E8),
    ),
    CategoryItem(
      title: 'Women',
      imagePath: 'assets/images/women.jpg',
      backgroundColor: const Color(0xFFFFE4E1),
    ),
    CategoryItem(
      title: 'Handloom',
      imagePath: 'assets/images/handloom.jpg',
      backgroundColor: const Color(0xFFE0E0E0),
    ),
    CategoryItem(
      title: 'Fabrics',
      imagePath: 'assets/images/fabrics.jpg',
      backgroundColor: const Color(0xFFFFE0B2),
    ),
  ];

  StoreCategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Select Your Store Category Here',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          // Instructions
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3CD),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFFFE69C)),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: Color(0xFF856404),
                  size: 20,
                ),
                SizedBox(width: 8),
                Text(
                  'You can select Max Three Options Here',
                  style: TextStyle(
                    color: Color(0xFF856404),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Categories Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GetBuilder<StoreCategoryController>(
                builder: (controller) => GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.1,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = controller.isCategorySelected(category.title);
                    final canSelect = controller.canSelectMore() || isSelected;

                    return GestureDetector(
                      onTap: () {
                        if (canSelect) {
                          controller.toggleCategory(category.title);
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFFF6B35)
                                : Colors.transparent,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            color: category.backgroundColor,
                            child: Stack(
                              children: [
                                // Background Image (placeholder)
                                Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        category.backgroundColor?.withOpacity(0.8) ?? Colors.grey.withOpacity(0.8),
                                        category.backgroundColor?.withOpacity(0.6) ?? Colors.grey.withOpacity(0.6),
                                      ],
                                    ),
                                  ),
                                  child: Icon(
                                    _getCategoryIcon(category.title),
                                    size: 60,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),

                                // Category Title
                                Positioned(
                                  bottom: 12,
                                  left: 12,
                                  child: Text(
                                    category.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      shadows: [
                                        Shadow(
                                          offset: Offset(1, 1),
                                          blurRadius: 3,
                                          color: Colors.black26,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                // Selection Indicator
                                if (isSelected)
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: Color(0xFFFF6B35),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),

                                // Disabled Overlay
                                if (!canSelect)
                                  Container(
                                    width: double.infinity,
                                    height: double.infinity,
                                    color: Colors.black.withOpacity(0.3),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Custom Category Input
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'If None Of Above Add Your Store Category Below',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3CD),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFFFE69C)),
                  ),
                  child: const Text(
                    'Add to ex. business category...',
                    style: TextStyle(
                      color: Color(0xFF856404),
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Continue Button (optional)
          GetBuilder<StoreCategoryController>(
            builder: (controller) => Container(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.selectedCategories.isNotEmpty
                      ? () {
                          // Handle continue action
                          Get.snackbar(
                            'Selected Categories',
                            controller.selectedCategories.join(', '),
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B35),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  child: Text(
                    controller.selectedCategories.isNotEmpty
                        ? 'Continue (${controller.selectedCategories.length}/3)'
                        : 'Select at least one category',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'men':
        return Icons.person;
      case 'women':
        return Icons.person_outline;
      case 'kids':
        return Icons.child_care;
      case 'handloom':
        return Icons.texture;
      case 'fabrics':
        return Icons.palette;
      default:
        return Icons.category;
    }
  }
}