import 'package:vyapo_app/features/merchant_registration/select_business/model/get_business_type_model.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class BusinessTypeRepository {
  BusinessTypeRepository({NetworkService? service})
      : _service = service ?? getIt<NetworkService>();

  final NetworkService _service;

  Future<List<BusinessTypeDatum>> fetchBusinessTypes() async {
    final dynamic resp = await _service.getRequest(
      EndPoint.getBusinessTypes,
      baseUrl: EndPoint.appBaseUrl,
    );

    if (resp is Map<String, dynamic>) {
      final model = GetBusinessTypeModel.fromJson(resp);
      return model.data ?? <BusinessTypeDatum>[];
    }
    if (resp is List) {
      return resp
          .map((e) => BusinessTypeDatum.fromJson((e as Map).cast<String, dynamic>()))
          .toList();
    }
    return <BusinessTypeDatum>[];
  }
}


