import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/themes/app_text_style.dart';

class GroupSearchField extends StatelessWidget {
   GroupSearchField({super.key});
final GroupController controller = Get.find<GroupController>();
  @override
  Widget build(BuildContext context) {
    

    return Container(
      decoration: BoxDecoration(
        color: AppColors.contentColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextFormField(
        controller: controller.searchController,
        onChanged: (value) {
          controller.update([controller.organizationListId]);
        },
        decoration: InputDecoration(
          hintText: "Search organizations...",
          hintStyle: AppTextStyle.mediumNormalText.copyWith(
            fontSize: 16,
            color: AppColors.textColor,
          ),
          prefixIcon: Container(
            padding: const EdgeInsets.all(12),
            child: const Icon(Icons.search, size: 24),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        keyboardType: TextInputType.text,
      ),
    );
  }
}
