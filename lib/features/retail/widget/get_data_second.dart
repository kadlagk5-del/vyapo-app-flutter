import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class GetSecondData extends StatelessWidget {
  const GetSecondData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _imageWidget(context),
      ],
    );
  }

  Widget _imageWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Image.asset(
            AppImages.onlineshopIcon,
            fit: BoxFit.contain,
          ),
        ),
        _vyapoTextWidget(context),
        10.height,
        _headerWidget(context),
      ],
    );
  }

  Widget _vyapoTextWidget(BuildContext context) {
    return Text(
      AppStrings.vyapoText,
      style: AppTextStyle.regularTextStyle.copyWith(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: AppColors.buttonColor,
      ),
    );
  }

  Widget _headerWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppStrings.connectText,
            style: AppTextStyle.regularTextStyle.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
          8.height,
          Text(
            AppStrings.smartText,
            style: AppTextStyle.regularTextStyle.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: AppColors.darkGreyColor,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}