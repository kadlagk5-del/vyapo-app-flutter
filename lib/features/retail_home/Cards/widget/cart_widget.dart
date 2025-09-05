import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class ProductCard extends StatelessWidget {
  final String productName;
  final String imageUrl;
  final List<Color> availableColors;
  final List<String> availableSizes;
  final double rating;
  final int reviewCount;
  final double price;
  final int quantity;
  final int totalPieces;

  const ProductCard({
    Key? key,
    required this.productName,
    required this.imageUrl,
    required this.availableColors,
    required this.availableSizes,
    required this.rating,
    required this.reviewCount,
    required this.price,
    this.quantity = 1,
    required this.totalPieces,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.bottomBgColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 80,
                      height: 100,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    16.width,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productName,
                            style: AppTextStyle.mediumHeader.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackTextColor,
                            ),
                          ),
                          8.height,
                          Row(
                            children: [
                              Text(AppStrings.colortext,
                                  style: AppTextStyle.smallHeader
                                      .copyWith(color: AppColors.sizetext)),
                              ...availableColors.map((color) => Container(
                                    margin: const EdgeInsets.only(right: 4),
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: color,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.greyColor,
                                        width: 1,
                                      ),
                                    ),
                                  )),
                            ],
                          ),
                          4.height,
                          Row(
                            children: [
                              Text(AppStrings.sizetext,
                                  style: AppTextStyle.mediumNormalText),
                              Text(availableSizes.join(', '),
                                  style: AppTextStyle.mediumHeader
                                      .copyWith(color: AppColors.sizetext)),
                            ],
                          ),
                          8.height,
                          Row(
                            children: [
                              ...List.generate(5, (index) {
                                return Icon(
                                  index < rating.floor()
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: AppColors.beer,
                                  size: 16,
                                );
                              }),
                              4.width,
                              Text(
                                rating.toString(),
                                style: AppTextStyle.mediumHeader.copyWith(
                                  fontSize: 12,
                                  color: AppColors.black,
                                ),
                              ),
                              Text(
                                ' ($reviewCount)',
                                style: AppTextStyle.mediumHeader.copyWith(
                                  fontSize: 12,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                12.height,
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.grayColor.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Qty: ',
                              style: AppTextStyle.mediumNormalText
                                  .copyWith(fontSize: 12)),
                          Text(quantity.toString(),
                              style: AppTextStyle.mediumNormalText
                                  .copyWith(fontSize: 12)),
                          SvgPicture.asset(
                            AppImages.downIcon,
                            color: AppColors.black,
                            height: 5,
                            width: 5,
                          ),
                        ],
                      ),
                    ),
                    30.width,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppStrings.fullsettext,
                            style: AppTextStyle.smallNormalText.copyWith(
                              color: AppColors.black,
                            )),
                        Text(
                          '₹$price',
                          style: AppTextStyle.mediumNormalText.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                8.height,
                Text(
                  'Pieces: $totalPieces',
                  style: AppTextStyle.mediumNormalText.copyWith(
                    fontSize: 12,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.grayColor, width: 1),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: PrimaryElevatedButton(
                    buttonColor: AppColors.bottomBgColor,
                    textColor: AppColors.black,
                    borderRadius: 0,
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppImages.removeIcon,
                          height: 16,
                          width: 16,
                        ),
                        6.width,
                        Text(
                          AppStrings.removetext,
                          style: AppTextStyle.mediumHeader.copyWith(
                            fontSize: 14,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(width: 1, height: 48, color: AppColors.greyColor),
                Expanded(
                  child: PrimaryElevatedButton(
                    buttonColor: AppColors.bottomBgColor,
                    textColor: AppColors.black,
                    borderRadius: 0,
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppImages.savekIcon,
                          height: 16,
                          width: 16,
                        ),
                        6.width,
                        Text(
                          AppStrings.savelatertext,
                          style: AppTextStyle.smallNormalText.copyWith(
                            fontSize: 14,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(width: 1, height: 48, color: AppColors.greyColor),
                Expanded(
                  child: PrimaryElevatedButton(
                    buttonColor: AppColors.bottomBgColor,
                    textColor: AppColors.black,
                    borderRadius: 0,
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppImages.boxIcon,
                          height: 16,
                          width: 16,
                        ),
                        6.width,
                        Text(
                          AppStrings.buynowtext,
                          style: AppTextStyle.smallNormalText.copyWith(
                            fontSize: 14,
                            color: AppColors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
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
