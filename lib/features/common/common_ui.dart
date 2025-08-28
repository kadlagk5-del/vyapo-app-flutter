import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/retail/controller/slider_controller.dart';
import 'package:vyapo_app/features/retail_home/controller/rating_controller.dart';
import 'package:vyapo_app/features/retail_home/widgets/custom_store_card.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';

class CommonUIWidget extends StatefulWidget {
  const CommonUIWidget({super.key});

  @override
  State<CommonUIWidget> createState() => _CommonUIWidgetState();
}

class _CommonUIWidgetState extends State<CommonUIWidget> {
  final RetailHomeController categoryController =
      Get.find<RetailHomeController>();
  final SliderController sliderController = Get.find<SliderController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.only(top: 5, bottom: 5, left: 12, right: 12),
              child: _customSectionHeader(
                title: AppStrings.editText,
                icon: Icons.my_location,
                onActionTap: () {},
              ),
            ),
            _buildCategories(size),
            _buildBannerSlider(size),
            _buildRecentlyViewed(size),
            _buildStoresNearby(size),
            10.height,
            _buildDiscountSection(size),
          ],
        ),
      ),
    );
  }

  Widget _customSectionHeader({
    required String title,
    required VoidCallback onActionTap,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.alertboxColor,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (icon != null) Icon(icon, color: AppColors.buttonColor, size: 18),
          Text(
            title,
            style: AppTextStyle.mediumNormalText.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.buttonColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(Size size) {
    return GetBuilder<RetailHomeController>(
      id: 'categories',
      builder: (controller) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
          height: size.height * 0.07,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
            itemBuilder: (context, index) {
              final isSelected = controller.selectedCategory == index;
              return GestureDetector(
                onTap: () => controller.changeCategory(index),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.05,
                    vertical: size.height * 0.008,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.yellowColor
                        : AppColors.bottomBgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      controller.categories[index],
                      style: AppTextStyle.mediumNormalText.copyWith(
                        fontSize: size.width * 0.035,
                        color: isSelected
                            ? AppColors.whiteColor
                            : AppColors.blackColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => SizedBox(width: size.width * 0.03),
            itemCount: controller.categories.length,
          ),
        );
      },
    );
  }

  Widget _buildBannerSlider(Size size) {
    final banners = [
      AppImages.offerImage,
      AppImages.offerImage,
      AppImages.offerImage,
    ];

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: PageView.builder(
            onPageChanged: (i) => sliderController.changeIndex(i),
            itemCount: banners.length,
            itemBuilder: (_, i) => Container(
              margin: EdgeInsets.all(size.width * 0.03),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size.width * 0.03),
                color: AppColors.grayColor,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(size.width * 0.03),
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
          builder: (controller) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              banners.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: size.width * 0.015),
                width: controller.selectedIndex == i
                    ? size.width * 0.12
                    : size.width * 0.12,
                height: size.height * 0.006,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: controller.selectedIndex == i
                      ? AppColors.buttonColor
                      : AppColors.lightBrownColor,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildRecentlyViewed(Size size) {
    final items = [
      AppImages.shirtImage,
      AppImages.bagImage,
      AppImages.coolstepImage,
      AppImages.littleImage,
      AppImages.sareeImage,
    ];

    return Padding(
      padding: EdgeInsets.all(size.width * 0.03),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.recentlyViewed,
            style: AppTextStyle.mediumNormalText.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: size.width * 0.045,
              color: AppColors.blackColor,
            ),
          ),
          SizedBox(height: size.height * 0.015),
          SizedBox(
            height: size.width * 0.20,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              itemBuilder: (_, i) => Container(
                margin: EdgeInsets.only(right: size.width * 0.04),
                child: Container(
                  width: size.width * 0.20,
                  height: size.width * 0.20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.buttonColor,
                      width: 2,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      items[i],
                      fit: BoxFit.cover,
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

  Widget _buildStoresNearby(Size size) {
    final storeImages = [
      AppImages.empireImage,
      AppImages.storeImage,
      AppImages.sareeImage,
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.peachBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.buttonColor,
          width: 1,
        ),
      ),
      height: size.height * 0.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.storesNearby,
                  style: AppTextStyle.largeHeader.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  AppStrings.seeAll,
                  style: AppTextStyle.mediumNormalText.copyWith(
                    color: AppColors.buttonColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: storeImages.length,
              itemBuilder: (_, i) => Container(
                margin: const EdgeInsets.only(right: 12),
                width: size.width * 0.5,
                child: CustomStoreCard(
                  storeName: "Empire Menswear $i",
                  category: AppStrings.defaultCategory,
                  imagePath: storeImages[i],
                  rating: 4.5,
                  reviews: 26,
                  onViewPressed: () {},
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountSection(Size size) {
    return GetBuilder<RetailHomeController>(
      id: 'discountItems',
      builder: (controller) {
        final discountItems = controller.discountItems;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.peachBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.buttonColor,
              width: 1,
            ),
          ),
          height: size.height * 0.42,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.discountSection,
                      style: AppTextStyle.largeHeader.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      AppStrings.seeAll,
                      style: AppTextStyle.mediumNormalText.copyWith(
                        color: AppColors.buttonColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              8.height,
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: discountItems.length,
                  itemBuilder: (_, i) {
                    final item = discountItems[i];
                    return Container(
                      width: size.width * 0.5,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.white,
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AspectRatio(
                            aspectRatio: 1,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                               item["image"] ?? AppImages.coolstepImage,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(size.width * 0.025),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["name"] ?? AppStrings.emailText,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.smallNormalText.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: size.width * 0.035,
                                  ),
                                ),
                                4.height,
                                Text(
                                  item["price"] ?? AppStrings.price,
                                  style: AppTextStyle.mediumNormalText.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.blackColor,
                                    fontSize: size.width * 0.045,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
