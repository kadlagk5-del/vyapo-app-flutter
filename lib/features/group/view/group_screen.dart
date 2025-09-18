import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import 'package:vyapo_app/features/group/widget/group_screen_widget.dart';
import '../../../utils/constants/app_colors.dart';

class GroupScreen extends StatelessWidget {
  GroupScreen({super.key});
  final GroupController controller = Get.put(GroupController());

  @override
  Widget build(BuildContext context) {
    controller.fetchGroupModel(); 

    return Scaffold(
      backgroundColor: AppColors.white,
      body: GroupScreenWidget(),
    );
  }
}
