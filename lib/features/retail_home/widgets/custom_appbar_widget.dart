import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class AppBarWidget extends StatelessWidget {
  final Color? backgroundColor;
  final double? elevation;

  const AppBarWidget({super.key, this.backgroundColor, this.elevation});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: elevation ?? 0,
      backgroundColor: backgroundColor,
      toolbarHeight: 65,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.only(left: 3, right: 10, top: 4, bottom: 4),
        child: Row(
          children: [
            Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.notes, color: Colors.orange, size: 28),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                );
              },
            ),
            Image.asset(
              AppImages.vyapologo,
              height: 30,
              fit: BoxFit.contain,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: AppColors.bottomBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppImages.settingsIcon,
                    color: AppColors.yellowColor,
                    height: 23,
                    width: 23,
                  ),
                ),
              ),
            ),
            10.width,
            GestureDetector(
              onTap: () {},
              child: Badge(
                backgroundColor: AppColors.yellowColor,
                smallSize: 8,
                alignment: Alignment.topRight,
                child: Container(
                  height: 38,
                  width: 38,
                  decoration: BoxDecoration(
                    color: AppColors.bottomBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppImages.bellIcon,
                      color: AppColors.yellowColor,
                      height: 23,
                      width: 23,
                    ),
                  ),
                ),
              ),
            ),
            12.width,
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.04,
              child: PrimaryElevatedButton(
                label: AppStrings.switchToText,
                onPressed: () {
                  context.push(AppRoutes.wholesaleWelcomeScreen);
                },
                buttonColor: AppColors.yellowColor,
                textColor: AppColors.whiteColor,
                borderRadius: 25,
                fontSize: MediaQuery.of(context).size.width * 0.030,
                textStyle: AppTextStyle.veryLargeHeader.copyWith(
                  fontSize: MediaQuery.of(context).size.width * 0.030,
                  color: AppColors.whiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
