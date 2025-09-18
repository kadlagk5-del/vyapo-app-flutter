import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/extension/sized_box_extension.dart';
import '../widget/group_screen_header_widget.dart';
import '../widget/organization_lists_widget.dart';

class GroupScreen extends StatelessWidget {
  GroupScreen({super.key});
  final GroupController controller = Get.put(GroupController());

  @override
  Widget build(BuildContext context) {
    controller.fetchGroupModel();

    return Scaffold(
      backgroundColor: const Color.fromARGB(58, 219, 219, 219),
      body: Column(
        children: [
          30.height,
          GroupScreenHeader(controller: controller),
          20.height,
          Expanded(
            child: OrganizationList(controller: controller),
          ),
        ],
      ),
    );
  }
}
