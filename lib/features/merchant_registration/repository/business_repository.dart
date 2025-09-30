import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class BusinessRepository {
  BusinessRepository({NetworkService? service})
      : _service = service ?? getIt<NetworkService>();

  final NetworkService _service;

  Future<Map<String, dynamic>?> createBusiness(Map<String, dynamic> payload) async {
    final dynamic resp = await _service.postRequest(
      EndPoint.createBusiness,
      body: payload,
      baseUrl: EndPoint.appBaseUrl,
    );
    if (resp is Map<String, dynamic>) return resp;
    return null;
  }
}


