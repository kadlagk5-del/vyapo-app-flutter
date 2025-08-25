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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        40.height,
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
            AppImages.threadPickIcon,
            fit: BoxFit.contain,
          ),
        ),
        35.height,
        _vyapoTextWidget(context),
        20.height,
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.discoverTopProducts,
          style: AppTextStyle.regularTextStyle.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        10.height,
        Text(
          AppStrings.fromBestNearbySellers,
          style: AppTextStyle.regularTextStyle.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        10.height,
        Text(
          AppStrings.atDiscountedPrices,
          style: AppTextStyle.regularTextStyle.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            color: AppColors.darkGreyColor,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
