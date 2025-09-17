import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/retail_home/controller/bottom_navigation_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  _BottomNavigationWidgetState createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  late BottomNavigationController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<BottomNavigationController>();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavigationController>(
      id: BottomNavigationController.navIndexKey,
      builder: (controller) {
        return Container(
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.whiteColor,
            selectedItemColor: AppColors.yellowColor,
            unselectedItemColor: AppColors.darkGreyColor,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 0,
            currentIndex: controller.selectedIndex,
            onTap: (index) {
              if (index == 1) {
                controller.changeIndex(index, context);
                context.push(AppRoutes.cartscreen);
              } else if (index == 0) {
                controller.changeIndex(index, context);
                context.go(AppRoutes.retailHomeScreen);
              } else if (index == 3) {
                controller.changeIndex(index, context);
                context.push(AppRoutes.productGridScreen);
              } else {
                controller.changeIndex(index, context);
                context.push(AppRoutes.profileScreen);
              }
            },
            items: [
              BottomNavigationBarItem(
                icon: _getIcon(AppImages.homeIcon, 0, controller),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: _getIcon(AppImages.cartIcon, 1, controller),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: _getIcon(AppImages.searchIcon, 2, controller),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: _getIcon(AppImages.heart, 3, controller),
                label: 'Wishlist',
              ),
              BottomNavigationBarItem(
                icon: _getIcon(AppImages.personIcon, 4, controller),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _getIcon(
      String asset, int index, BottomNavigationController controller) {
    bool isSelected = controller.selectedIndex == index;

    return Container(
      padding: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.yellowColor.withOpacity(0.2)
            : AppColors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SvgPicture.asset(
        asset,
        height: 24,
        width: 24,
        color: isSelected ? AppColors.yellowColor : AppColors.darkGreyColor,
      ),
    );
  }
}
