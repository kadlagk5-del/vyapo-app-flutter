import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';

import '../model/group_model.dart';

class GroupRepo {
  static final _instance = GroupRepo._internal();
  GroupRepo._internal();
  factory GroupRepo() {
    return _instance;
  }

  final NetworkService _service = getIt<NetworkService>();
  Future<GroupModel?> groupModelRepo({
    required String clientId,
  }) async {
    try {
      final response = await _service.getRequest(
        EndPoint.groupScreenUrl,
        baseUrl: EndPoint.appBaseUrl,
        queryParameters: {
          "client_id": clientId,
        },
      );
      return GroupModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }
}
