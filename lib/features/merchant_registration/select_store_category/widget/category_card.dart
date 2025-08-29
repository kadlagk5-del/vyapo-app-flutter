import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/Controller/store_category_controller.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/widget/custom_dialog_widget';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

// ---- Category Model ----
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

// ---- Info Box ----
class InfoBox extends StatelessWidget {
  const InfoBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CD),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFFE69C)),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: Color(0xFF856404), size: 20),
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
    );
  }
}

// ---- Category Card ----
class CategoryCard extends StatelessWidget {
  final CategoryItem category;
  final bool isSelected;
  final bool canSelect;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    required this.canSelect,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ फक्त Men आणि Fabrics वरच्या उजव्या कोपऱ्यात
    final bool showTopRight =
        category.title == 'Men' || category.title == 'Fabrics';

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFFF6B35) : Colors.transparent,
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
          child: Stack(
            children: [
              // Background Image
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(category.imagePath),
                    fit: BoxFit.fill,
                    colorFilter: canSelect
                        ? null
                        : ColorFilter.mode(
                            Colors.black.withOpacity(0.3),
                            BlendMode.darken,
                          ),
                  ),
                ),
              ),

              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.4),
                    ],
                  ),
                ),
              ),

              // ✅ Title Position (condition आधारित)
              Positioned(
                top: showTopRight ? 15 : null,
                right: showTopRight ? 15 : null,
                bottom: showTopRight ? null : 15,
                left: showTopRight ? null : 25,
                child: Text(
                  category.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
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

              // ✅ Selection Indicator (fixed bottom-left)
              if (isSelected)
                Positioned(
                  bottom: 8,
                  left: 8,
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
            ],
          ),
        ),
      ),
    );
  }
}

// ---- Custom Category Input ----
class CustomCategoryInput extends StatelessWidget {
  final StoreCategoryController controller;

  const CustomCategoryInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'If None Of Above Add Your Store Category Below',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: PrimaryElevatedButton(
              buttonColor: const Color(0xFFFFF3CD), // background color
              textColor: const Color(0xFF856404), // text color
              label: 'Add to ex. business category...',
              onPressed: () => _openAddCategoryDialog(context),
              borderRadius: 8,
              padding: const EdgeInsets.symmetric(vertical: 16),
              fontSize: 16,
              // borderColor: const Color(0xFFFFE69C), // outline color
            ),
          ),
        ],
      ),
    );
  }

  void _openAddCategoryDialog(BuildContext context) {
    final textCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text('Add Custom Category'),
          content: TextField(
            controller: textCtrl,
            decoration: const InputDecoration(
              hintText: 'Enter business category',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final value = textCtrl.text.trim();
                if (value.isEmpty) {
                  Get.snackbar(
                    'Empty',
                    'Please enter a category name.',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                  return;
                }
                if (!controller.canSelectMore() &&
                    !controller.isCategorySelected(value)) {
                  Get.snackbar(
                    'Limit reached',
                    'You can select up to ${controller.maxSelections} categories.',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                  return;
                }
                controller.toggleCategory(value);
                Navigator.of(ctx).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
