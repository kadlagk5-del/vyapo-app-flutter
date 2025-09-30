import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/features/store_details/models/get_all_product_model.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class ProductRepository {
  final NetworkService _networkService = getIt();

  Future<List<ProductDatum>> fetchProducts({String? clientId, int page = 1, int limit = 10}) async {
    final String resolvedClientId = clientId ??
        (GetStorage().read(LocalStorageKeyStrings.clientId) ?? '').toString();
    if (resolvedClientId.isEmpty) return [];

    // API expects POST with body {page, limit}
    final dynamic resp = await _networkService.postRequest(
      EndPoint.getAllProducts(resolvedClientId),
      body: {
        'page': page,
        'limit': limit,
      },
    );

    if (resp is List) {
      return resp
          .map((e) => ProductDatum.fromJson((e as Map).cast<String, dynamic>()))
          .toList();
    }
    if (resp is Map && resp['data'] is List) {
      final List data = resp['data'];
      return data
          .map((e) => ProductDatum.fromJson((e as Map).cast<String, dynamic>()))
          .toList();
    }
    return [];
  }
}


