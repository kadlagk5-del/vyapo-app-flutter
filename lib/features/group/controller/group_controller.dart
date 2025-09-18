import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';

import '../model/group_model.dart';
import '../repo/group_repo.dart';

class GroupController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final GroupRepo _repo = GroupRepo();

  GroupModel? groupModelResponse;
  var organizationListId = "orgList";
  bool isLoading = false;

  String errorMessage = "";

  List<String> tags = [];
  Map<String, String> tagAndId = {};

  Future<void> fetchGroupModel() async {
    try {
      isLoading = true;
      errorMessage = "";
      update([organizationListId]);

      final box = GetStorage();
      final clientId = box.read(LocalStorageKeyStrings.clientId) ?? "";

      final response = await _repo.groupModelRepo(clientId: clientId);

      if (response == null || response.clients.isEmpty) {
        groupModelResponse = null;
        tags.clear();
        tagAndId.clear();
        errorMessage = "No organizations found";
      } else {
        groupModelResponse = response;

        tags.clear();
        tagAndId.clear();

        for (var client in response.clients) {
          for (var org in client.orgnDetails) {
            if (org.orgnName.isNotEmpty) {
              tags.add(org.orgnName);
              tagAndId[org.orgnName] = client.id;
            }
          }
        }
        errorMessage = "";
      }
    } catch (e) {
      groupModelResponse = null;
      tags.clear();
      tagAndId.clear();
      errorMessage = "Error fetching data: $e";
    } finally {
      isLoading = false;
      update([organizationListId]);
    }
  }

  void selectClient({required String clientId}) {
    GetStorage().write(LocalStorageKeyStrings.clientId, clientId);
  }

  List<String> get filteredTags {
    if (searchController.text.isEmpty) {
      return tags;
    }
    return tags
        .where((tag) =>
            tag.toLowerCase().contains(searchController.text.toLowerCase()))
        .toList();
  }
}
