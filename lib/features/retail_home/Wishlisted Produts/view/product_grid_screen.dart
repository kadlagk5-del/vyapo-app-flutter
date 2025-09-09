import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vyapo_app/features/retail_home/Wishlisted%20Produts/Widget/product_card.dart';
import 'package:vyapo_app/features/retail_home/Wishlisted%20Produts/controller/product_controller.dart';
import 'package:vyapo_app/features/retail_home/widgets/custom_appbar_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/bottom_navigation_widget.dart';
import 'package:vyapo_app/utils/widgets/custom_drawar_widget.dart';

class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ProductController.getProducts();
    double width = MediaQuery.of(context).size.width;
    double ratio = width < 600
        ? 0.65
        : width < 900
            ? 0.65
            : 0.75;

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(),
      ),
      drawer: DrawerWidget(),
      bottomNavigationBar: const BottomNavigationWidget(),
      backgroundColor: AppColors.white,
      body: ListView(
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 250,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: ratio,
              ),
              itemCount: products.length,
              itemBuilder: (_, i) => ProductCard(products[i]),
            ),
          ),
        ],
      ),
    );
  }
}
