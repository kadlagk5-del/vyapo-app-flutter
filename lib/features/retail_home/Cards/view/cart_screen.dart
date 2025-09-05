import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:vyapo_app/features/retail_home/Cards/controller/cart_controller.dart';
import 'package:vyapo_app/features/retail_home/widgets/custom_appbar_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/bottom_navigation_widget.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/widgets/custom_drawar_widget.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController();

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(),
      ),
      drawer: DrawerWidget(),
      bottomNavigationBar: const BottomNavigationWidget(),
      backgroundColor: AppColors.white,
      body: ListView(
        children: [
          Container(
            color: AppColors.bottomBgColor,
            padding: const EdgeInsets.only(
              top: 14,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    AppImages.backArrowIcon,
                    color: AppColors.black,
                  ),
                ),
                16.width,
                Text(
                  AppStrings.mycarttext,
                  style: AppTextStyle.largeHeader.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(left: 15, right: 15),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.3),
                  blurRadius: 4,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            AppStrings.delivertext,
                            style: AppTextStyle.mediumHeader,
                          ),
                          10.width,
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 4, vertical: 4),
                            child: SizedBox(
                              height: 28,
                              child: PrimaryElevatedButton(
                                buttonColor: AppColors.homebutton,
                                textColor: AppColors.blackColor,
                                label: AppStrings.home,
                                textStyle:
                                    AppTextStyle.regularTextStyle.copyWith(
                                  fontSize: 15,
                                  color: AppColors.blackColor,
                                ),
                                onPressed: () {},
                                borderRadius: 4,
                              ),
                            ),
                          ),
                        ],
                      ),
                      4.height,
                      Text(
                        AppStrings.olatext,
                        style: AppTextStyle.smallNormalText.copyWith(
                          color: AppColors.black,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      6.height,
                    ],
                  ),
                ),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 4),
                        child: SizedBox(
                          height: 28,
                          child: PrimaryElevatedButton(
                            buttonColor: AppColors.white,
                            textColor: AppColors.blackColor,
                            label: AppStrings.changetext,
                            textStyle: AppTextStyle.regularTextStyle.copyWith(
                              fontSize: 15,
                              color: AppColors.resendOtpTextColor,
                            ),
                            onPressed: () {},
                            borderRadius: 4,
                            borderSide: const BorderSide(
                              color: AppColors.lightGreyColor,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ...controller.products,
        ],
      ),
    );
  }
}
