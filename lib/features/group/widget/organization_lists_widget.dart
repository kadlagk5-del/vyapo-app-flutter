import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import 'package:vyapo_app/features/group/model/group_model.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

import 'custom_organization_card.dart';

class OrganizationList extends StatelessWidget {
  OrganizationList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    try {
      Get.find<GroupController>();

      return GetBuilder<GroupController>(
        id: GroupController.loadingId,
        builder: (controller) {
          if (controller.isLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  16.height,
                  const Text('Loading organizations...'),
                ],
              ),
            );
          }
          return _buildContent(controller);
        },
      );
    } catch (e) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: AppColors.redColorDark),
            16.height,
            Text('Error loading organizations'),
          ],
        ),
      );
    }
  }

  Widget _buildContent(GroupController controller) {
    return GetBuilder<GroupController>(
      id: GroupController.errorId,
      builder: (controller) {
        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                16.height,
                Text(
                  controller.errorMessage,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.largeNormalText.copyWith(fontSize: 16),
                ),
                16.height,
                ElevatedButton(
                  onPressed: () => controller.retryWithAuth(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return _buildData(controller);
      },
    );
  }

  Widget _buildData(GroupController controller) {
    return GetBuilder<GroupController>(
      id: GroupController.dataId,
      builder: (controller) {
        if (controller.groupModelResponse == null ||
            controller.groupModelResponse!.clients.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.business_outlined, size: 64, color: Colors.grey),
                16.height,
                Text(
                  'No organizations found',
                  style: AppTextStyle.largeNormalText
                      .copyWith(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          );
        }
        return _buildList(controller);
      },
    );
  }

  Widget _buildList(GroupController controller) {
    return GetBuilder<GroupController>(
      id: GroupController.searchId,
      builder: (controller) {
        final filteredClients = controller.groupModelResponse!.clients
            .map((client) {
              final filteredOrgs = client.orgnDetails.where((org) {
                final query = controller.searchText.toLowerCase();
                return org.orgnName.toLowerCase().contains(query) ||
                    org.address.toLowerCase().contains(query);
              }).toList();

              return {
                "client": client,
                "orgs": filteredOrgs,
              };
            })
            .where((entry) => (entry["orgs"] as List).isNotEmpty)
            .toList();

        if (filteredClients.isEmpty) {
          return const Center(child: Text("No matching organizations"));
        }

        return RefreshIndicator(
          onRefresh: () => controller.refreshData(),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            itemCount: filteredClients.length,
            itemBuilder: (context, clientIndex) {
              final orgs = filteredClients[clientIndex]["orgs"] as List;
              final Client client =
                  filteredClients[clientIndex]["client"] as Client;

              return Column(
                children: orgs.map((org) {
                  return OrganizationCard(
                    title: org.orgnName,
                    subtitle: org.address,
                    // Persist the selected client_id, not organization id
                    onTap: () => controller.selectClient(clientId: client.id),
                  );
                }).toList(),
              );
            },
          ),
        );
      },
    );
  }
}
