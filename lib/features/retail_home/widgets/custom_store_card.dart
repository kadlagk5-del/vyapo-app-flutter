import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/retail_home/controller/rating_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class CustomStoreCard extends StatelessWidget {
  final String storeName;
  final String category;
  final String imagePath;
  final double rating;
  final int reviews;
  final VoidCallback onViewPressed;

  const CustomStoreCard({
    super.key,
    required this.storeName,
    required this.category,
    required this.imagePath,
    required this.rating,
    required this.reviews,
    required this.onViewPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: AppColors.lightButtonColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 8, right: 8),
            child: Text(
              storeName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.mediumNormalText.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Text(
              category,
              style: AppTextStyle.smallNormalText.copyWith(
                color: AppColors.greyColor,
                fontSize: 13,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 4),
            child: Row(
              children: [
                Text(
                  rating.toStringAsFixed(1),
                  style: AppTextStyle.mediumNormalText.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                4.width,
                Row(
                  children: List.generate(
                    5,
                    (i) => Icon(
                      i < rating.floor()
                          ? Icons.star
                          : (i < rating ? Icons.star_half : Icons.star_border),
                      size: 16,
                      color: AppColors
                      .darkOrangeColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 4),
            child: Text(
              "$reviews Reviews",
              style: AppTextStyle.smallNormalText.copyWith(
                fontSize: 12,
                color:AppColors.blackColor
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 40,
                  width: 100,
                  child: PrimaryElevatedButton(
                    label: "View",
                    onPressed: onViewPressed,
                    buttonColor: AppColors.darkOrangeColor,
                    textColor: AppColors.whiteColor,
                    borderRadius: 12,
                    fontSize: 14,
                  ),
                ),
                GetBuilder<RetailHomeController>(
                  id: storeName,
                  builder: (ctrl) => IconButton(
                    onPressed: () => ctrl.toggleFavorite(storeName),
                    icon: Icon(
                      ctrl.isFavorite(storeName)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
