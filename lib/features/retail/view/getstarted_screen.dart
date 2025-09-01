import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/retail/controller/slider_controller.dart';
import 'package:vyapo_app/features/retail/widget/get_data_first.dart';
import 'package:vyapo_app/features/retail/widget/get_data_second.dart';
import 'package:vyapo_app/features/retail/widget/get_data_third.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class GetStartScreen extends StatelessWidget {
  const GetStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          Expanded(
            flex: 8,
            child: _sliderWidget(context),
          ),
          18.height,
          _buttonWidget(context),
          20.height,
          _centerWidget(context),
          35.height,
        ],
      ),
    );
  }

  Widget _sliderWidget(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: CarouselSlider.builder(
            itemCount: 3,
            itemBuilder: (BuildContext context, int index, int realIndex) {
              switch (index) {
                case 0:
                  return const GetFirstData();
                case 1:
                  return const GetSecondData();
                case 2:
                  return const GetThirdData();
                default:
                  return const SizedBox();
              }
            },
            options: CarouselOptions(
              height: double.infinity,
              viewportFraction: 1.0,
              autoPlayInterval: const Duration(seconds: 5),
              autoPlay: true,
              initialPage: 0,
              enableInfiniteScroll: true,
              onPageChanged: (index, reason) {
                final SliderController controller =
                    Get.find<SliderController>();
                controller.changeIndex(index);
              },
            ),
          ),
        ),
        GetBuilder<SliderController>(
          id: SliderController.indicatorKey,
          builder: (controller) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: controller.selectedIndex == index ? 12 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: controller.selectedIndex == index
                        ? AppColors.yellowColor
                        : AppColors.textFormFieldColor,
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }

  Widget _buttonWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: SizedBox(
        width: double.infinity,
        child: PrimaryElevatedButton(
          buttonColor: AppColors.darkOrangeColor,
          textColor: AppColors.blackTextColor,
          label: AppStrings.letsGetStarted,
          textStyle: AppTextStyle.regularTextStyle.copyWith(
            fontSize: MediaQuery.of(context).size.width * 0.04,
            color: AppColors.blackColor,
          ),
          onPressed: () {
            context.push(AppRoutes.loginScreen);
          },
          borderRadius: 12,
          padding: const EdgeInsets.symmetric(vertical: 16),
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _centerWidget(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppStrings.alreadyHaveAccount,
                style: AppTextStyle.regularTextStyle.copyWith(
                  color: AppColors.alreadyaccount,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              8.width,
              GestureDetector(
                onTap: () {
                  context.push(AppRoutes.loginScreen);
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.darkBodyColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
