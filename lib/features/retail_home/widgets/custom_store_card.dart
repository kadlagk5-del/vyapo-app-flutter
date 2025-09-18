import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/retail_home/controller/rating_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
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
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 3,
        color: AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(size.width * 0.03),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(size.width * 0.03),
              ),
              child: Image.asset(
                imagePath,
                height: size.height * 0.18,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.025,
                vertical: size.height * 0.006,
              ),
              child: Text(
                storeName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.mediumNormalText.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: size.width * 0.04,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
              child: Text(
                category,
                style: AppTextStyle.smallNormalText.copyWith(
                  color: AppColors.greyColor,
                  fontSize: size.width * 0.032,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: size.width * 0.025,
                top: size.height * 0.006,
              ),
              child: Row(
                children: [
                  Text(
                    rating.toStringAsFixed(1),
                    style: AppTextStyle.mediumNormalText.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: size.width * 0.035,
                    ),
                  ),
                  4.width,
                  Row(
                    children: List.generate(
                      5,
                      (i) => Icon(
                        i < rating.floor()
                            ? Icons.star
                            : (i < rating
                                ? Icons.star_half
                                : Icons.star_border),
                        size: size.width * 0.04,
                        color: AppColors.darkOrangeColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: size.width * 0.025,
                top: size.height * 0.004,
              ),
              child: Text(
                "$reviews Reviews",
                style: AppTextStyle.smallNormalText.copyWith(
                  fontSize: size.width * 0.03,
                  color: AppColors.blackColor,
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.025,
                vertical: size.height * 0.01,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: size.height * 0.045,
                    width: size.width * 0.25,
                    child: PrimaryElevatedButton(
                      label: "View",
                      onPressed: () {
                        context.push(AppRoutes.storeDetailsScreen);
                      },
                      buttonColor: AppColors.darkOrangeColor,
                      textColor: AppColors.whiteColor,
                      borderRadius: size.width * 0.03,
                      fontSize: size.width * 0.035,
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
                        color: AppColors.redColorDark,
                        size: size.width * 0.06,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
