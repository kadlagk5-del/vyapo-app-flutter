import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../controller/store_details_controller.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreDetailsController>(
      id: "products",
      builder: (controller) {
        final products = controller.filteredProducts;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Products",
                    style: AppTextStyle.mediumNormalText
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  DropdownButtonHideUnderline(
                    child: Container(
                      height: 30,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.prodouctdropdownColor,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: DropdownButton<String>(
                        value: controller.selectedValue,
                        icon:
                            const Icon(Icons.expand_more, color: Colors.black),
                        items: [
                          DropdownMenuItem(
                              value: "All",
                              child: Text("All",
                                  style: AppTextStyle.smallNormalText.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600))),
                          DropdownMenuItem(
                              value: "Men",
                              child: Text("Men",
                                  style: AppTextStyle.smallNormalText.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600))),
                          DropdownMenuItem(
                              value: "Women",
                              child: Text("Women",
                                  style: AppTextStyle.smallNormalText.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600))),
                          DropdownMenuItem(
                              value: "Kids",
                              child: Text("Kids",
                                  style: AppTextStyle.smallNormalText.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600))),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            controller.changeCategory(value);
                          }
                        },
                        dropdownColor: Colors.white,
                        style: AppTextStyle.mediumNormalText.copyWith(
                          color: Colors.black,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: controller.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : controller.errorMessage.isNotEmpty
                      ? Center(child: Text(controller.errorMessage))
                      : GridView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: products.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 0.7,
                          ),
                          itemBuilder: (context, index) {
                            final product = products[index];
                            final imageUrl = (product.media?.isNotEmpty ?? false)
                                ? (product.media!.first.mediaUrl ?? '')
                                : '';
                            final price = (product.variants?.isNotEmpty ?? false)
                                ? (product.variants!.first.regularPrice ?? 0)
                                : 0;
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: imageUrl.isNotEmpty
                                          ? Image.network(
                                              imageUrl,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) => Container(
                                                color: Colors.grey[200],
                                                child: const Icon(Icons.image_not_supported),
                                              ),
                                            )
                                          : Container(
                                              color: Colors.grey[200],
                                              child: const Icon(Icons.image),
                                            ),
                                    ),
                                  ),
                                  8.height,
                                  Text(
                                    product.name ?? '-',
                                    style: AppTextStyle.mediumNormalText.copyWith(
                                        fontSize: 12, fontWeight: FontWeight.w600),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  4.height,
                                  Text(
                                    price > 0 ? "₹ $price" : "₹ -",
                                    style: AppTextStyle.mediumNormalText.copyWith(
                                        fontWeight: FontWeight.w700, fontSize: 17),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
            ),
          ],
        );
      },
    );
  }
}
