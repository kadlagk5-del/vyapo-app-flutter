import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/widgets/bottom_navigation_widget.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/constants/app_strings/app_strings.dart';
import '../widget/header_profile_card_widget.dart';
import '../widget/tab_bar_widget.dart';

class StoreDetailsScreen extends StatelessWidget {
  const StoreDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          const ProfileCard(
            coverImage: AppImages.storeDetailsHeaderBackgroundImage,
            storeImage: AppImages.storeDetailsHeaderprofileImage,
            name: AppStrings.companyNameText,
            location: AppStrings.locationText,
            badgeText: AppStrings.manufacturerText,
            connections: 12,
            messages: 23,
          ),
          20.height,
          Expanded(
            child: TabBarWidget(),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigationWidget(),
    );
  }
}
