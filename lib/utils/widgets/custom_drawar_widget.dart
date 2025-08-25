import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class DrawerWidget extends StatelessWidget {
  // final DrawerDataController _drawerController = Get.find();
  // final RefreshTokenController _controller = Get.find();

  DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bottomBgColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back Icon
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            child: Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black, size: 24),
                onPressed: () {
                  context.pop();
                },
              ),
            ),
          ),

          // // Drawer Items
          // GetBuilder<DrawerDataController>(
          //   builder: (controller) {
          //     return Column(
          //       children: [
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.home,
          //           title: AppStrings.dhomeText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.dhomeText);
          //             context.push(Routes.retailHome);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.dhomeText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.dashboard,
          //           title: AppStrings.dashbordText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.dashbordText);
          //             context.push(Routes.dashboard);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.dashbordText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.store,
          //           title: AppStrings.myStoreText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.myStoreText);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.myStoreText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.inventory,
          //           title: AppStrings.productInquirytext,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.productInquirytext);
          //             context.push(Routes.productInquiryScreen);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.productInquirytext,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.shopping_cart,
          //           title: AppStrings.myOrderText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.myOrderText);
          //             context.push(Routes.myOrders);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.myOrderText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.info,
          //           title: AppStrings.aboutText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.aboutText);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.aboutText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.chat,
          //           title: AppStrings.contactUsText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.contactUsText);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.contactUsText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.layers,
          //           title: AppStrings.appVersionText,
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.appVersionText);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.appVersionText,
          //         ),
          //         _buildDrawerItem(
          //           context,
          //           icon: Icons.description,
          //           title: "termsAndConditionsText",
          //           onTap: () {
          //             controller.updateSelectedItem(AppStrings.termsAndConditionsText);
          //           },
          //           isSelected: controller.selectedItem == AppStrings.termsAndConditionsText,
          //         ),
          //       ],
          //     );
          //   },
          // ),

          const Spacer(),

          // Logout Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: PrimaryElevatedButton(
              label: "logout",
              buttonColor: AppColors.darkOrangeColor,
              textColor: Colors.white,
              borderRadius: 10,
              height: 45,
              width: double.infinity,
              onPressed: () {
                _dialogBoxWidget(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required bool isSelected,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Colors.orange : Colors.black,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.orange : Colors.black,
        ),
      ),
      tileColor: isSelected ? Colors.white : Colors.transparent,
      onTap: onTap,
    );
  }

  Future _dialogBoxWidget(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.popUpColor,
          title:  Text(
            "logout",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'Are you sure to logout?',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () {
                // LocalStorageUtils.clear();
                // _controller.gotoSplashScreen(context);
              },
              child: const Text("Yes", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
