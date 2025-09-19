import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';

import '../../../utils/extension/sized_box_extension.dart';
import '../widget/group_screen_header_widget.dart';
import '../widget/organization_lists_widget.dart';

class GroupScreen extends StatelessWidget {
  GroupScreen({super.key});
  final GroupController controller = Get.find<GroupController>();

  @override
  Widget build(BuildContext context) {
    controller.fetchGroupModel();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          30.height,
          const GroupScreenHeader(),
          20.height,
          Expanded(
            child: OrganizationList(),
          ),
        ],
      ),
    );
  }
}
