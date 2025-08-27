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
  late RetailHomeController categoryController;
  late SliderController sliderController;

  @override
  void initState() {
    super.initState();

    categoryController = Get.find<RetailHomeController>();
    sliderController = Get.find<SliderController>();
  }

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
            5.height,
            _buildBannerSlider(size),
            _buildRecentlyViewed(size),
            _buildStoresNearby(size),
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
        return SizedBox(
          height: size.height * 0.06,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            itemBuilder: (context, index) {
              final isSelected = controller.selectedCategory == index;
              return GestureDetector(
                onTap: () => controller.changeCategory(index),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.yellowColor
                        : AppColors.bottomBgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    controller.categories[index],
                    style: AppTextStyle.mediumNormalText.copyWith(
                      color: isSelected
                          ? AppColors.whiteColor
                          : AppColors.blackColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => 10.width,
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
        SizedBox(
          height: size.height * 0.28,
          child: PageView.builder(
            onPageChanged: (i) => sliderController.changeIndex(i),
            itemCount: banners.length,
            itemBuilder: (_, i) => Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.grayColor),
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
          builder: (controller) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              banners.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: 45,
                height: 6,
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
      padding: const EdgeInsets.only(left: 12, right: 12, top: 10, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.recentlyViewed,
            style: AppTextStyle.mediumNormalText.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: AppColors.blackColor),
          ),
          10.height,
          SizedBox(
            height: size.height * 0.1,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: items.length,
              itemBuilder: (_, i) => Container(
                margin: const EdgeInsets.only(right: 15),
                child: Container(
                  width: size.width * 0.15,
                  height: size.width * 0.15,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.buttonColor,
                      width: 2.5,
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.peachBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: AppColors.buttonColor.withOpacity(0.3), width: 1),
          ),
          height: size.height * 0.42,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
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
    );
  }

  Widget _buildDiscountSection(Size size) {
    return GetBuilder<RetailHomeController>(
      id: 'discountItems',
      builder: (controller) {
        final discountItems = controller.discountItems;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
            Container(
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
              height: size.height * 0.38,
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
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.asset(
                            item["image"]!,
                            height: size.height * 0.23,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["name"]!,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.smallNormalText.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                               4.height,
                                Row(
                                  children: [
                                    Text(
                                      item["price"]!,
                                      style: AppTextStyle.mediumNormalText
                                          .copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.blackColor,
                                        fontSize: 18,
                                      ),
                                    ),
                                  
                                  ],
                                ),
                              ],
                            ),
                          ),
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
