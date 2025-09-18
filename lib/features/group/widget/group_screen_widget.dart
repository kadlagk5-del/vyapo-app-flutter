import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/themes/app_text_style.dart';

// ignore: must_be_immutable
class GroupScreenWidget extends StatelessWidget {
  GroupScreenWidget({super.key});
  GroupController controller = Get.find<GroupController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          30.height,
          _buildHeader(),
          20.height,
          Expanded(
            child: GetBuilder<GroupController>(
              id: controller.organizationListId,
              builder: (controller) {
                if (controller.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.errorMessage.isNotEmpty) {
                  return Center(child: Text(controller.errorMessage));
                }
                if (controller.groupModelResponse == null ||
                    controller.groupModelResponse!.clients.isEmpty) {
                  return const Center(child: Text("No organizations found"));
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  itemCount: controller.groupModelResponse!.clients.length,
                  itemBuilder: (context, clientIndex) {
                    final client =
                        controller.groupModelResponse!.clients[clientIndex];

                    return Column(
                      children: client.orgnDetails.map((org) {
                        return InkWell(
                          onTap: () {
                            controller.selectClient(clientId: client.id);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.contentColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color.fromARGB(60, 193, 193, 193),
                                  ),
                                  child: const Icon(
                                    Icons.business,
                                    color: Colors.black,
                                    size: 28,
                                  ),
                                ),
                                16.width,
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        org.orgnName,
                                        style: AppTextStyle.mediumNormalText
                                            .copyWith(
                                          color: AppColors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      6.height,
                                      Text(
                                        org.address,
                                        style: AppTextStyle.mediumNormalText
                                            .copyWith(
                                          color: AppColors.black,
                                          fontSize: 14,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                12.width,
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color.fromARGB(60, 199, 198, 198),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: AppColors.black,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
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
          _buildSearchField(),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.contentColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextFormField(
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
