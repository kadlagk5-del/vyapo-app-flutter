import 'package:flutter/material.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';

import '../../../utils/extension/sized_box_extension.dart';
import '../../../utils/themes/app_text_style.dart';
import 'group_search_field.dart';

class GroupScreenHeader extends StatelessWidget {
  final GroupController controller;
  const GroupScreenHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Organizations",
            style: AppTextStyle.mediumHeader.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.grey[800],
            ),
          ),
          6.height,
          Text(
            "Select your organization to continue",
            style: AppTextStyle.mediumNormalText.copyWith(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w400,
            ),
          ),
          20.height,
          GroupSearchField(controller: controller),
        ],
      ),
    );
  }
}
