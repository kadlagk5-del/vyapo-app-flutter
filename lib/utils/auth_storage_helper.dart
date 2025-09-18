import 'package:get_storage/get_storage.dart';

import 'constants/app_strings/local_storage_key_strings.dart';
import 'dependency_locator.dart';
import 'networks/network_service.dart';

class AuthStorageHelper {
  static Future<void> saveLoginResponse(Map<String, dynamic> response) async {
    final NetworkService service = getIt<NetworkService>();

    final String accessToken = (response['access_token'] ?? '').toString();
    final String refreshToken = (response['refresh_token'] ?? '').toString();
    final Map<String, dynamic>? user =
        (response['user'] is Map) ? response['user'] as Map<String, dynamic> : null;

    await GetStorage().write(LocalStorageKeyStrings.loginResp, response);
    await GetStorage().write(LocalStorageKeyStrings.authToken, accessToken);
    await GetStorage().write(LocalStorageKeyStrings.refreshToken, refreshToken);
    await GetStorage().write(LocalStorageKeyStrings.loggedInUserId, user?['id']);

    final String firstName = (user?['first_name'] ?? '').toString();
    final String lastName = (user?['last_name'] ?? '').toString();
    final String userName = ('$firstName $lastName').trim();
    await GetStorage().write(LocalStorageKeyStrings.userName, userName);
    await GetStorage().write(LocalStorageKeyStrings.isLogin, true);

    service.updateAuthToken(accessToken);
  }

  static String? get accessToken => GetStorage().read(LocalStorageKeyStrings.authToken);
  static String? get refreshToken => GetStorage().read(LocalStorageKeyStrings.refreshToken);
  static bool get isLoggedIn => GetStorage().read(LocalStorageKeyStrings.isLogin) == true;
}
