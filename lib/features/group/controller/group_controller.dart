import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

import '../model/group_model.dart';
import '../repo/group_repo.dart';

class GroupController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final GroupRepo _repo = GroupRepo();

  GroupModel? groupModelResponse;
  var organizationListId = "orgList";
  bool isLoading = false;

  String errorMessage = "";
  String searchText = "";

  List<String> tags = [];
  Map<String, String> tagAndId = {};

  static const String loadingId = "loading";
  static const String errorId = "error";
  static const String dataId = "data";
  static const String searchId = "search";

  @override
  void onInit() {
    super.onInit();
    
    isLoading = true;
    errorMessage = "";
    groupModelResponse = null;
    tags.clear();
    tagAndId.clear();
    update([loadingId]);
    
    _initializeAndFetchData();
  }

  @override
  void onReady() {
    super.onReady();
  }

  Future<void> _initializeAndFetchData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 500));
      
      final box = GetStorage();
      final authToken = box.read(LocalStorageKeyStrings.authToken) ?? "";
      
      if (authToken.isNotEmpty) {
        final networkService = getIt<NetworkService>();
        networkService.updateAuthToken(authToken);
      }
      
      await fetchGroupModel();
    });
  }

  Future<void> fetchGroupModel() async {
    try {
      isLoading = true;
      errorMessage = "";
      update([loadingId]);

      if (!_ensureAuthentication()) {
        return;
      }

      final box = GetStorage();
      final clientId = box.read(LocalStorageKeyStrings.clientId) ?? "";

      final response = await _repo.groupModelRepo(clientId: clientId.isEmpty ? "" : clientId);

      if (response == null || response.clients.isEmpty) {
        groupModelResponse = null;
        tags.clear();
        tagAndId.clear();
        errorMessage = "No organizations found";
        update([dataId, errorId]);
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
        update([dataId]);
      }
    } catch (e) {
      groupModelResponse = null;
      tags.clear();
      tagAndId.clear();
      errorMessage = "Error fetching data: $e";
      update([dataId, errorId]);
    } finally {
      isLoading = false;
      update([loadingId]);
    }
  }

  void selectClient({required String clientId}) {
    GetStorage().write(LocalStorageKeyStrings.clientId, clientId);
  }

  Future<void> refreshData() async {
    final box = GetStorage();
    final authToken = box.read(LocalStorageKeyStrings.authToken) ?? "";
    if (authToken.isNotEmpty) {
      final networkService = getIt<NetworkService>();
      networkService.updateAuthToken(authToken);
    }
    
    await fetchGroupModel();
  }

  Future<void> retryWithAuth() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final box = GetStorage();
    final authToken = box.read(LocalStorageKeyStrings.authToken) ?? "";
    if (authToken.isNotEmpty) {
      final networkService = getIt<NetworkService>();
      networkService.updateAuthToken(authToken);
    }
    
    await fetchGroupModel();
  }

  bool get needsData => groupModelResponse == null;

  bool _ensureAuthentication() {
    final box = GetStorage();
    final authToken = box.read(LocalStorageKeyStrings.authToken) ?? "";
    final isLogin = box.read(LocalStorageKeyStrings.isLogin) ?? false;
    
    if (authToken.isEmpty || !isLogin) {
      errorMessage = "Authentication required. Please login again.";
      isLoading = false;
      update([errorId, loadingId]);
      return false;
    }
    
    final networkService = getIt<NetworkService>();
    networkService.updateAuthToken(authToken);
    
    return true;
  }

  void updateSearchText(String text) {
    searchText = text;
    update([searchId]);
  }

  List<String> get filteredTags {
    if (searchText.isEmpty) {
      return tags;
    }
    return tags
        .where((tag) =>
            tag.toLowerCase().contains(searchText.toLowerCase()))
        .toList();
  }
}
