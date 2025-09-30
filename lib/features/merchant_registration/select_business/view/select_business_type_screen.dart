import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/controller/business_type_controller.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/widget/business_card_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class SelectBusinessTypeScreen extends StatelessWidget {
  const SelectBusinessTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BusinessTypeController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 42, horizontal: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                20.width,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset(
                    AppImages.backArrowIcon,
                    height: 13,
                    width: 15,
                    color: AppColors.blackColor,
                  ),
                ),
                    20.height,
                    Text(
                      AppStrings.selectyourBusinessText,
                      style: AppTextStyle.largeHeader,
                    ),
                  ],
                ),
              ],
            ),
            10.height,
            Expanded(
              child: Column(
                children: [
                  GetBuilder<BusinessTypeController>(
                    id: controller.loadingId,
                    builder: (c) {
                      if (c.isLoading) {
                        return const Padding(
                          padding: EdgeInsets.only(top: 32),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  GetBuilder<BusinessTypeController>(
                    id: controller.errorId,
                    builder: (c) {
                      if (c.errorMessage.isNotEmpty) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 32),
                          child: Column(
                            children: [
                              Text(c.errorMessage),
                              8.height,
                              ElevatedButton(
                                onPressed: () => c.fetchBusinessTypes(),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  Expanded(
                    child: GetBuilder<BusinessTypeController>(
                      id: controller.businessList,
                      builder: (c) {
                        return ListView.builder(
                          itemCount: c.businessTypes.length,
                          itemBuilder: (context, index) {
                            final item = c.businessTypes[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: BusinessCardWidget(
                                title: item.businessType ?? '',
                                description: null,
                                imagePath: null,
                                isImageOnRight: index % 2 == 0,
                                onTap: () {
                                  c.selectBusinessType(index);
                                  context.push(AppRoutes.selectBusinessCtegoryScreen);
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
