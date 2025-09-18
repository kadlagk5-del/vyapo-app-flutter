import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/constants/app_strings/app_strings.dart';

class ProfileCard extends StatelessWidget {
  final String coverImage;
  final String storeImage;
  final String name;
  final String location;
  final String badgeText;
  final int connections;
  final int messages;

  const ProfileCard({
    super.key,
    required this.coverImage,
    required this.storeImage,
    required this.name,
    required this.location,
    required this.badgeText,
    required this.connections,
    required this.messages,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20))),
              child: Image.asset(
                coverImage,
                width: double.infinity,
                height: 165,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
                top: 15,
                left: 10,
                child: SvgPicture.asset(AppImages.circularBackArrowIcon)),
                
            Positioned(
              top: 120,
              left: 20,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(storeImage),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.manufacturerButtonColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          badgeText,
                          style: AppTextStyle.mediumNormalText.copyWith(
                            color: AppColors.black,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 45, left: 12),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: AppTextStyle.mediumNormalText.copyWith(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              location,
                              style: AppTextStyle.mediumNormalText.copyWith(
                                  color: AppColors.locationTextColor,
                                  fontSize: 15),
                            ),
                            6.height,
                            Container(
                              height: 32,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 40),
                              decoration: BoxDecoration(
                                color: AppColors.connectButtonColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Center(
                                child: Text(
                                  AppStrings.connectText,
                                  style: AppTextStyle.mediumNormalText.copyWith(
                                      color: AppColors.black,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15),
                                ),
                              ),
                            )
                          ],
                        ),
                        30.width,
                        Column(
                          children: [
                            SvgPicture.asset(
                              AppImages.shareImage,
                              height: 30,
                              width: 30,
                            ),
                            10.height,
                            SvgPicture.asset(
                              AppImages.chatboxImage,
                              height: 25,
                              width: 30,
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        40.height,
        Padding(
          padding: const EdgeInsets.only(top: 60, left: 8, right: 8),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 27,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.connectionsButtonColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      AppStrings.connectionsText,
                      style: AppTextStyle.mediumNormalText
                          .copyWith(color: AppColors.black, fontSize: 14),
                    ),
                  ),
                ),
              ),
              12.width,
              Expanded(
                child: Container(
                  height: 27,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.connectionsButtonColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      AppStrings.contactUsText,
                      style: AppTextStyle.mediumNormalText
                          .copyWith(color: AppColors.black, fontSize: 14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
