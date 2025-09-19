import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/features/Profile/model/profile_model.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class ProfileRepository {
  ProfileRepository({NetworkService? service}) : _service = service ?? getIt<NetworkService>();

  final NetworkService _service;

  String? get _clientId => GetStorage().read(LocalStorageKeyStrings.clientId);
  String? get _userId => GetStorage().read(LocalStorageKeyStrings.loggedInUserId);

  Future<UserProfileModel> fetchProfile() async {

    final resp = await _service.getRequest("${EndPoint.getProfileData}/$_clientId/user/$_userId");
    final Map<String, dynamic> data = resp is Map<String, dynamic>
        ? resp
        : (resp is List && resp.isNotEmpty && resp.first is Map)
            ? resp.first as Map<String, dynamic>
            : <String, dynamic>{};
    return UserProfileModel.fromJson(data);
  }

  Future<UserProfileModel> updateProfile(UserProfileModel model, {String? clientId, String? userId}) async {
    final String cid = clientId ?? _clientId ?? '';
    final String uid = userId ?? _userId ?? model.id;
    final path = EndPoint.updateUserProfilePath(clientId: cid, userId: uid);

    final body = model.toJson();
    final resp = await _service.putRequest(path, body: body);
    final Map<String, dynamic> data = resp is Map<String, dynamic>
        ? resp
        : <String, dynamic>{};
    return UserProfileModel.fromJson(data.isNotEmpty ? data : {...body, 'id': uid, 'client_id': cid});
  }
}


