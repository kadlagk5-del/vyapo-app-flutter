import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

import '../../../utils/constants/app_strings/app_strings.dart';
import '../controller/store_details_controller.dart';

class ReviewWidget extends StatelessWidget {
  ReviewWidget({super.key});

  final StoreDetailsController controller = Get.find<StoreDetailsController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
            decoration: BoxDecoration(
              color: AppColors.ratingContainerColor,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.nextBtnColor, width: 1.5),
            ),
            child: Column(
              children: [
                Text("4.0",
                    style: AppTextStyle.smallHeader
                        .copyWith(fontSize: 25, fontWeight: FontWeight.w800)),
                4.height,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < 4 ? Icons.star : Icons.star_border,
                      color: AppColors.nextBtnColor,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          15.height,
          Text(AppStrings.reviewsText,
              style: AppTextStyle.smallHeader
                  .copyWith(fontSize: 16, fontWeight: FontWeight.w600)),
          10.height,
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: controller.reviews.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.textBackgroundColor,
                        child: Text(
                          controller.reviews[index][0],
                          style: AppTextStyle.smallHeader.copyWith(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: AppColors.manufacturerButtonColor),
                        ),
                      ),
                      10.width,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Row(
                                  children: List.generate(
                                    5,
                                    (starIndex) => Icon(
                                      starIndex < controller.reviews[index][3]
                                          ? Icons.star
                                          : Icons.star_border,
                                      color: AppColors.nextBtnColor,
                                      size: 16,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  controller.reviews[index][2],
                                  style: AppTextStyle.smallHeader.copyWith(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            4.height,
                            Text(
                              controller.reviews[index][1],
                              style: AppTextStyle.smallHeader.copyWith(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            6.height,
                            Text(
                              controller.reviews[index][4],
                              style: AppTextStyle.smallHeader.copyWith(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            8.height,
                            SizedBox(
                              height: 25,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: controller.reviews[index][5].length,
                                itemBuilder: (context, imgIndex) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 5),
                                    child: Image.asset(
                                      controller.reviews[index][5][imgIndex],
                                      height: 50,
                                      width: 30,
                                    ),
                                  );
                                },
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
          )
        ],
      ),
    );
  }
}
