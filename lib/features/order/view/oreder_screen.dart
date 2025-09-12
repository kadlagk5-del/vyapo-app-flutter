import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/order/controller/order_bottom_controller.dart';
import 'package:vyapo_app/features/order/order.dart';

import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrderHistoryController>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 25),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              color: AppColors.bottomBgColor,
              padding: const EdgeInsets.only(
                top: 14,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: SvgPicture.asset(
                      AppImages.backArrowIcon,
                      color: AppColors.black,
                    ),
                  ),
                  16.width,
                  Text(
                    AppStrings.wishlistext,
                    style: AppTextStyle.largeHeader.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
            10.height,
            Center(
              child: SizedBox(
                height: 36,
                width: MediaQuery.of(context).size.width * 0.85,
                child: CustomTextField(
                  controller: TextEditingController(),
                  hintText: 'Search your products',
                  keyboardType: TextInputType.text,
                  onChanged: controller.setSearchText,
                  errorText: null,
                  fillColor: AppColors.white,
                  borderRadius: 12,
                  hintStyle: AppTextStyle.largeHeader.copyWith(
                    color: AppColors.greyColor,
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12),
                      child: SvgPicture.asset(
                        AppImages.searchbar,
                        height: 22,
                        width: 24,
                        color: AppColors.resendOtpTextColor,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: AppColors.resendOtpTextColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: AppColors.resendOtpTextColor, width: 1.5),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: AppColors.resendOtpTextColor, width: 1.5),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: AppColors.resendOtpTextColor, width: 1.5),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                  ),
                ),
              ),
            ),
            5.height,
            ...List.generate(controller.products.length, (index) {
              final product = controller.products[index];
              return ProductCard(
                deliveryDate: product["deliveryDate"],
                productName: product["productName"],
                rating: product["rating"],
                hasReview: product["hasReview"],
                productImage: product["img"],
              );
            }),
          ],
        ),
      ),
    );
  }
}
