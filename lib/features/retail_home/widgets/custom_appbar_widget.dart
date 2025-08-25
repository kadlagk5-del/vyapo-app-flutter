import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(65);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.whiteColor,
      elevation: 0,
      toolbarHeight: 65,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.orange, size: 28),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),

            Text(
              AppStrings.vyapoText,
              style: AppTextStyle.regularTextStyle.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.buttonColor,
              ),
            ),

            const Spacer(),

            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                color: AppColors.bottomBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: SvgPicture.asset(
                  AppImages.settingsIcon,
                  color: AppColors.yellowColor,
                  height: 20,
                  width: 20,
                ),
                onPressed: () {},
              ),
            ),

            const SizedBox(width: 12),

            Badge(
              backgroundColor: AppColors.yellowColor,
              smallSize: 8,
              child: Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: AppColors.bottomBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: SvgPicture.asset(
                    AppImages.bellIcon,
                    color: AppColors.yellowColor,
                    height: 20,
                    width: 20,
                  ),
                  onPressed: () {},
                ),
              ),
            ),

            12.width,

            PrimaryElevatedButton(
              label: "Switch To",
              onPressed: () {},
              buttonColor: AppColors.yellowColor,
              textColor: AppColors.whiteColor,
              borderRadius: 30,
            
              fontSize: 14,
            ),
          ],
        ),
      ),
    );
  }
}
