import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class StoreCard extends StatelessWidget {
  final String storeName;
  final String categories;
  final String distance;
  final double rating;
  final int reviewCount;
  final String imageUrl;

  const StoreCard({
    Key? key,
    required this.storeName,
    required this.categories,
    required this.distance,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.otpInputBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.radioText,
                        child: const Icon(
                          Icons.store,
                          color: AppColors.white,
                          size: 30,
                        ),
                      );
                    },
                  ),
                ),
              ),
              12.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      storeName,
                      style: AppTextStyle.mediumHeader.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    4.height,
                    Text(
                      categories,
                      style: AppTextStyle.mediumNormalText.copyWith(
                        fontSize: 14,
                        color: AppColors.radioText,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppImages.point,
                          height: 15,
                          width: 15,
                        ),
                        4.width,
                        Flexible(
                          child: Text(
                            distance,
                            style: AppTextStyle.smallNormalText.copyWith(
                              fontSize: 12,
                              color: AppColors.darkgreenColor,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(5, (starIndex) {
                      return SvgPicture.asset(
                        AppImages.star,
                        height: 15,
                        width: 15,
                        color: AppColors.ratingColor,
                      );
                    }),
                  ),
                  4.height,
                  Text(
                    '$reviewCount Reviews',
                    style: AppTextStyle.smallNormalText.copyWith(
                      fontSize: 12,
                      color: AppColors.buttonColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          12.height,
          Padding(
            padding: const EdgeInsets.only(left: 30),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxWidth = constraints.maxWidth;

                final connectBtnWidth = (maxWidth * 0.30).clamp(80, 120);
                final reviewBtnWidth = (maxWidth * 0.45).clamp(100, 160);

                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: connectBtnWidth.toDouble(),
                      height: 40,
                      child: PrimaryElevatedButton(
                        buttonColor: AppColors.connectButtonColor,
                        textColor: AppColors.black,
                        borderRadius: 8,
                        onPressed: () {
                          print('Connect pressed for $storeName');
                        },
                        label: 'Connect',
                        textStyle: AppTextStyle.mediumNormalText.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    12.width,
                    SizedBox(
                      width: reviewBtnWidth.toDouble(),
                      height: 40,
                      child: PrimaryElevatedButton(
                        buttonColor: AppColors.lightBrownColor,
                        textColor: AppColors.black,
                        borderRadius: 8,
                        onPressed: () {
                          print('Rate And Review pressed for $storeName');
                        },
                        label: 'Rate And Review',
                        textStyle: AppTextStyle.mediumNormalText.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
