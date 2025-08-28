// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/retail_home/controller/bottom_navigation_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class DrawerWidget extends StatelessWidget {
  final BottomNavigationController controller =
      Get.find<BottomNavigationController>();

  DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bottomBgColor,
      width: 300,
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage(AppImages.profileImage),
                  ),
                  18.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Rohit Paithankar",
                          style: AppTextStyle.largeHeader.copyWith(
                            fontSize: MediaQuery.of(context).size.width * 0.045,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        3.height,
                        Text(
                          "Software Developer",
                          style: AppTextStyle.mediumNormalText.copyWith(
                            fontSize: MediaQuery.of(context).size.width * 0.035,
                            fontWeight: FontWeight.w500,
                            color: AppColors.darkGreyColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(
                      AppImages.backArrowIcon,
                      height: 13,
                      width: 15,
                      color: AppColors.blackColor,
                    ),
                  ),
                ],
              ),
            ),
            10.height,
            GetBuilder<BottomNavigationController>(
              id: BottomNavigationController.drawerKey,
              builder: (controller) {
                return Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _buildDrawerItem(
                        context,
                        title: AppStrings.home,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.home);
                        },
                        isSelected: controller.selectedItem == AppStrings.home,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.dashboard,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.dashboard);
                        },
                        isSelected:
                            controller.selectedItem == AppStrings.dashboard,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.myStore,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.myStore);
                        },
                        isSelected:
                            controller.selectedItem == AppStrings.myStore,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.productInquiry,
                        onTap: () {
                          controller
                              .updateSelectedItem(AppStrings.productInquiry);
                        },
                        isSelected: controller.selectedItem ==
                            AppStrings.productInquiry,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.myOrder,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.myOrder);
                        },
                        isSelected:
                            controller.selectedItem == AppStrings.myOrder,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.about,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.about);
                        },
                        isSelected: controller.selectedItem == AppStrings.about,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.contactUs,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.contactUs);
                        },
                        isSelected:
                            controller.selectedItem == AppStrings.contactUs,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.appVersion,
                        onTap: () {
                          controller.updateSelectedItem(AppStrings.appVersion);
                        },
                        isSelected:
                            controller.selectedItem == AppStrings.appVersion,
                      ),
                      _buildDrawerItem(
                        context,
                        title: AppStrings.termsAndConditions,
                        onTap: () {
                          controller.updateSelectedItem(
                              AppStrings.termsAndConditions);
                        },
                        isSelected: controller.selectedItem ==
                            AppStrings.termsAndConditions,
                      ),
                    ],
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(17),
              child: GestureDetector(
                onTap: () {
                  _showLogoutDialog(context);
                },
                child: Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.whiteColor,
                      width: 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.logout,
                          style: AppTextStyle.largeNormalText.copyWith(
                            color: AppColors.blackColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            fontFamily: AppTextStyle.fontFamily,
                          ),
                        ),
                        const Spacer(flex: 2),
                        const Icon(
                          Icons.logout,
                          color: AppColors.darkOrangeColor,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required String title,
    required VoidCallback onTap,
    required bool isSelected,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        leading: Container(
          width: 10,
          height: 33,
          decoration: BoxDecoration(
            color:
                isSelected ? AppColors.darkOrangeColor : AppColors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        title: Text(
          title,
          style: isSelected
              ? AppTextStyle.mediumHeader.copyWith(
                  color: AppColors.darkOrangeColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                )
              : AppTextStyle.mediumNormalText.copyWith(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        tileColor: isSelected ? AppColors.whiteColor : AppColors.transparent,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.popUpColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Padding(
            padding: const EdgeInsets.only(left: 7, right: 7),
            child: Row(
              children: [
                Text(
                  AppStrings.logout,
                  style: AppTextStyle.largeHeader.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                const Spacer(flex: 2),
                const Icon(
                  Icons.logout,
                  color: AppColors.darkOrangeColor,
                  size: 24,
                ),
              ],
            ),
          ),
          content: Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: Text(
              AppStrings.logoutConfirmation,
              style: AppTextStyle.largeNormalText.copyWith(
                color: AppColors.blackColor,
                fontWeight: FontWeight.w400,
                fontFamily: AppTextStyle.fontFamily,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 4, right: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      height: 42,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                         border:
                            Border.all(color: AppColors.blackColor, width: 1),
                        color: AppColors.greyColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () => context.pop(),
                        child: Text(
                          AppStrings.noText,
                          style: AppTextStyle.largeNormalText.copyWith(
                            color: AppColors.blackColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  20.width,
                  Expanded(
                    child: Container(
                      height: 42,
                      margin: const EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        color: AppColors.alertboxColor,
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: AppColors.redColorDark, width: 1),
                      ),
                      child: TextButton(
                        onPressed: () {
                          context.pop();
                          context.push(AppRoutes.welcomeScreen);
                        },
                        child: Text(
                          AppStrings.yesText,
                          style: AppTextStyle.largeNormalText.copyWith(
                            color: AppColors.redColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
