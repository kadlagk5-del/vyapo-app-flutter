import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class GetThirdData extends StatelessWidget {
  const GetThirdData({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: height * 0.2),
          _imageWidget(context),
        ],
      ),
    );
  }

  Widget _imageWidget(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Image.asset(
            AppImages.shopcartIcon,
            fit: BoxFit.contain,
            height: MediaQuery.of(context).size.height * 0.3,
          ),
        ),
        _vyapoTextWidget(context),
        SizedBox(height: MediaQuery.of(context).size.height * 0.025),
        _headerWidget(context),
      ],
    );
  }

  Widget _vyapoTextWidget(BuildContext context) {
    return Text(
      AppStrings.vyapoText,
      style: AppTextStyle.regularTextStyle.copyWith(
        fontSize: MediaQuery.of(context).size.width * 0.1,
        fontWeight: FontWeight.bold,
        color: AppColors.buttonColor,
      ),
    );
  }

  Widget _headerWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.03),
      child: Column(
        children: [
          Text(
            AppStrings.ecommerceText,
            style: AppTextStyle.regularTextStyle.copyWith(
              fontSize: MediaQuery.of(context).size.width * 0.045,
              fontWeight: FontWeight.w400,
              color: AppColors.blackColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.015),
          Text(
            AppStrings.servicesText,
            style: AppTextStyle.regularTextStyle.copyWith(
              fontSize: MediaQuery.of(context).size.width * 0.045,
              fontWeight: FontWeight.w400,
             color: AppColors.blackColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}