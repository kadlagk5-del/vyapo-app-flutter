import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/features/Profile/model/profile_model.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

import '../../group/model/group_model.dart' as group;

class ProfileRepository {
  ProfileRepository({NetworkService? service})
      : _service = service ?? getIt<NetworkService>();

  final NetworkService _service;

  String? get _clientId => GetStorage().read(LocalStorageKeyStrings.clientId);
  String? get _userId =>
      GetStorage().read(LocalStorageKeyStrings.loggedInUserId);

  Future<String> _ensureClientId() async {
    final String current = (_clientId ?? '').toString();
    if (current.isNotEmpty) return current;

    final resp = await _service.getRequest(
      EndPoint.groupScreenUrl,
      baseUrl: EndPoint.appBaseUrl,
      queryParameters: null,
    );
    final model = group.GroupModel.fromJson(resp);
    if (model.clients.isNotEmpty) {
      final firstId = model.clients.first.id;
      if (firstId.isNotEmpty) {
        await GetStorage().write(LocalStorageKeyStrings.clientId, firstId);
        return firstId;
      }
    }
    throw Exception('Client ID not set');
  }

  Future<UserProfileModel> fetchProfile() async {
    final String cid = await _ensureClientId();
    final String uid = (_userId ?? '').toString();
    if (uid.isEmpty) {
      throw Exception('User ID not set');
    }

    // Use clients endpoint which returns { message, user, clients }
    final resp = await _service.getRequest(
      EndPoint.groupScreenUrl,
      baseUrl: EndPoint.appBaseUrl,
      queryParameters: {"client_id": cid},
    );
    final Map<String, dynamic> data =
        resp is Map<String, dynamic> ? resp : <String, dynamic>{};
    return UserProfileModel.fromJson(data);
  }

  Future<UserProfileModel> updateProfile(UserProfileModel model,
      {String? clientId, String? userId}) async {
    final String cid = clientId ?? _clientId ?? '';
    final String uid = userId ?? _userId ?? model.clients?.first.id ?? "";
    final path = EndPoint.updateUserProfilePath(clientId: cid, userId: uid);

    final body = model.toJson();
    final resp = await _service.putRequest(path, body: body);
    final Map<String, dynamic> data =
        resp is Map<String, dynamic> ? resp : <String, dynamic>{};
    return UserProfileModel.fromJson(
        data.isNotEmpty ? data : {...body, 'id': uid, 'client_id': cid});
  }
}
