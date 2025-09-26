import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/retail_home/Wishlisted%20Produts/controller/product_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class ProductCard extends StatelessWidget {
  final Product p;
  const ProductCard(this.p, {super.key});

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 3)],
        ),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(0)),
                child: Image.asset(
                  p.img,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.mediumHeader.copyWith(
                                fontSize: 13, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 4),
                          Text(
                            p.price,
                            style: AppTextStyle.mediumHeader.copyWith(
                                fontSize: 13, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Text(p.rating),
                              4.width,
                              SvgPicture.asset(
                                AppImages.star,
                                height: 12,
                                width: 16,
                              ),
                              4.width,
                              Text("| ${p.reviews}",
                                  style: AppTextStyle.mediumNormalText
                                      .copyWith(fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          height: 30,
                          child: PrimaryElevatedButton(
                            buttonColor: AppColors.resendOtpTextColor,
                            textColor: AppColors.white,
                            label: AppStrings.buytext,
                            textStyle: AppTextStyle.mediumNormalText.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.white),
                            onPressed: () {
                              context.push(AppRoutes.orderHistoryScreen);
                            },
                            borderRadius: 4,
                          ),
                        ),
                        Spacer(),
                        SvgPicture.asset(
                          AppImages.removeIcon,
                          height: 16,
                          width: 16,
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      );
}
