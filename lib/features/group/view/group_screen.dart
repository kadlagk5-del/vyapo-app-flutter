import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';

import '../../../utils/extension/sized_box_extension.dart';
import '../widget/group_screen_header_widget.dart';
import '../widget/organization_lists_widget.dart';

class GroupScreen extends StatefulWidget {
  const GroupScreen({super.key});

  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> {
  late GroupController controller;

  @override
  void initState() {
    super.initState();
    try {
      controller = Get.put(GroupController());
    } catch (e) {
      if (Get.isRegistered<GroupController>()) {
        controller = Get.find<GroupController>();
      } else {
        controller = Get.put(GroupController());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            30.height,
            const GroupScreenHeader(),
            20.height,
            Expanded(
              child: OrganizationList(),
            ),
          ],
        ),
      ),
    );
  }
}
