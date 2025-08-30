import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class GetFirstData extends StatelessWidget {
  const GetFirstData({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: height * 0.1), 
          _imageWidget(context),
        ],
      ),
    );
  }

  Widget _imageWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Image.asset(
            AppImages.threadPickIcon,
            fit: BoxFit.contain,
            height: MediaQuery.of(context).size.height * 0.3, 
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.05),
        _vyapoTextWidget(context),
        SizedBox(height: MediaQuery.of(context).size.height * 0.03),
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
    return Column(
      children: [
        Text(
          AppStrings.discoverTopProducts,
          style: AppTextStyle.regularTextStyle.copyWith(
            fontSize: MediaQuery.of(context).size.width * 0.045,
            fontWeight: FontWeight.w400,
            color: AppColors.blackColor,
          ),
          textAlign: TextAlign.center,
        ),
        10.height,
        Text(
          AppStrings.fromBestNearbySellers,
          style: AppTextStyle.regularTextStyle.copyWith(
            fontSize: MediaQuery.of(context).size.width * 0.045,
            fontWeight: FontWeight.w400,
           color: AppColors.blackColor,
          ),
          textAlign: TextAlign.center,
        ),
        10.height,
        Text(
          AppStrings.atDiscountedPrices,
          style: AppTextStyle.regularTextStyle.copyWith(
            fontSize: MediaQuery.of(context).size.width * 0.045,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGreyColor,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

}
