import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';

import 'custom_organization_card.dart';

class OrganizationList extends StatelessWidget {
  OrganizationList({
    super.key,
  });
  final GroupController controller = Get.find<GroupController>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<GroupController>(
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

        final filteredClients = controller.groupModelResponse!.clients
            .map((client) {
              final filteredOrgs = client.orgnDetails.where((org) {
                final query = controller.searchController.text.toLowerCase();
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

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          itemCount: filteredClients.length,
          itemBuilder: (context, clientIndex) {
            final orgs = filteredClients[clientIndex]["orgs"] as List;

            return Column(
              children: orgs.map((org) {
                return OrganizationCard(
                  title: org.orgnName,
                  subtitle: org.address,
                  onTap: () => controller.selectClient(clientId: org.id),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }
}
