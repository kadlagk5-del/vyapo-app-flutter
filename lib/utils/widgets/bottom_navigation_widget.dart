// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/retail_home/controller/bottom_navigation_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  _BottomNavigationWidgetState createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  final BottomNavigationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavigationController>(
      builder: (controller) {
        return BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.bottomBgColor,
          selectedItemColor: AppColors.selectedValueColor,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
            BottomNavigationBarItem(
              icon: _getIcon(AppImages.homeIcon, 0, controller),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _getIcon(AppImages.cartIcon, 1, controller),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _getIcon(AppImages.searchIcon, 2, controller),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _getIcon(AppImages.heart, 3, controller),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: _getIcon(AppImages.personIcon, 4, controller),
              label: '',
            ),
          ],
          // currentIndex: controller.selectedIndex,
          // onTap: (index) {
          //   controller.changeIndex(index, context);
          // },
        );
      },
    );
  }

  Widget _getIcon(String asset, int index, BottomNavigationController controller) {
    return SvgPicture.asset(
      asset,
      height: 25,
      width: 25,
   color: AppColors.acceptButtonColor,
    );
  }
}
