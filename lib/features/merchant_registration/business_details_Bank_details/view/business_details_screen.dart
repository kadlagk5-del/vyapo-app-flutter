import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/controller/business_details_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
class BusinessDetailsPage extends StatelessWidget {
  const BusinessDetailsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessDetailsController>(
      init: BusinessDetailsController(),
      builder: (controller) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgPicture.asset(AppImages.backArrowIcon),
                        PrimaryElevatedButton(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 0, vertical: 0),
                          height: 20,
                          width: 44,
                          label: AppStrings.skipText,
                          onPressed: () {},
                          textColor: AppColors.buttonTextColor,
                          buttonColor: AppColors.lightButtonColor,
                        ),
                      ],
                    ),
                    10.height,
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Text(
                        AppStrings.businessDetailsText,
                        style: AppTextStyle.veryLargeHeader
                            .copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    10.height,
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.8,
                      child: PageView.builder(
                        controller: controller.pageController,
                        itemCount: controller.pages.length,
                        onPageChanged: controller.changePage,
                        itemBuilder: (context, index) {
                          return controller.pages[index];
                        },
                      ),
                    ),
                    10.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.pages.length,
                        (index) => GetBuilder<BusinessDetailsController>(
                          id: BusinessDetailsController().pageIndicatorId,
                          builder: (controller) {
                            return Container(
                              margin: const EdgeInsets.all(4),
                              width: controller.currentPage == index ? 12 : 8,
                              height: controller.currentPage == index ? 12 : 8,
                              decoration: BoxDecoration(
                                color: controller.currentPage == index
                                    ? AppColors.nextBtnColor
                                    : AppColors.lightGreyColor,
                                shape: BoxShape.circle,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    GetBuilder<BusinessDetailsController>(
                      id: controller.submitId,
                      builder: (c) {
                        return Column(
                          children: [
                            if (c.submitError.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Text(c.submitError, style: AppTextStyle.mediumHeader.copyWith(color: Colors.red)),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: PrimaryElevatedButton(
                                buttonColor: AppColors.nextBtnColor,
                                width: double.infinity,
                                textColor: AppColors.blackTextColor,
                                fontSize: 20,
                                borderRadius: 12,
                                height: 50,
                                onPressed: c.isSubmitting
                                    ? null
                                    : () async {
                                        if (controller.currentPage < controller.pages.length - 1) {
                                          controller.nextPage();
                                        } else {
                                          await controller.submit();
                                          if (controller.submitError.isEmpty) {
                                            // Navigate on success
                                            context.push(AppRoutes.thankyouscreen);
                                          }
                                        }
                                      },
                                label: c.isSubmitting ? 'Please wait...' : AppStrings.nextText,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
