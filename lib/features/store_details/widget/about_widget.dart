import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_strings/app_strings.dart';
import '../../../utils/themes/app_text_style.dart';
import '../controller/store_details_controller.dart';

class AboutWidget extends StatelessWidget {
  AboutWidget({super.key});
  final StoreDetailsController controller = Get.find<StoreDetailsController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          GetBuilder<StoreDetailsController>(
            id: controller.addressId,
            builder: (controller) {
              return _DetailsCard(
                title: AppStrings.addressText,
                isOpen: controller.isAddressOpen,
                onTap: controller.toggleAddress,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "GM Arcade,",
                      style: AppTextStyle.smallHeader.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                   6.height,
                    Text(
                      AppStrings.locationDetailText,
                      style: AppTextStyle.smallHeader.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                   8.height,
                    Text(
                      "Pin Code 444805",
                      style: AppTextStyle.smallHeader.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          GetBuilder<StoreDetailsController>(
            id: controller.contactId,
            builder: (controller) {
              return _DetailsCard(
                title: AppStrings.contactDetailsText,
                isOpen: controller.isContactOpen,
                onTap: controller.toggleContact,
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text(
                        "Call: ",
                        style: AppTextStyle.smallHeader.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "9890229131",
                        style: AppTextStyle.smallHeader.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ]),
                    6.height,
                    Row(children: [
                      Text(
                        "EmailID:",
                        style: AppTextStyle.smallHeader.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        AppStrings.emailIdText,
                        style: AppTextStyle.smallHeader.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ]),
                    6.height,
                    Row(children: [
                      Text(
                        "Mob:",
                        style: AppTextStyle.smallHeader.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        " 9890229131",
                        style: AppTextStyle.smallHeader.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ]),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ignore: non_constant_identifier_names
  Widget _DetailsCard({
    required String title,
    required Widget content,
    required bool isOpen,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        Container(
          height: 38,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.addressTabColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  AnimatedRotation(
                    turns: isOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.keyboard_arrow_down),
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          child: isOpen
              ? Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.addressDataContainerColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white70),
                  ),
                  child: content,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
