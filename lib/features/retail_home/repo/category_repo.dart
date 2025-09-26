import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/features/retail_home/models/category_model.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class CategoryRepository {
  final NetworkService _networkService = getIt();

  Future<List<CategoryModel>> fetchCategories({String? clientId}) async {
    final String resolvedClientId = clientId ??
        (GetStorage().read(LocalStorageKeyStrings.clientId) ?? '').toString();
    if (resolvedClientId.isEmpty) return [];

    final String path = EndPoint.getProductCategories(resolvedClientId);
    final dynamic resp = await _networkService.getRequest(path);

    if (resp is List) {
      return resp
          .map((e) => CategoryModel.fromJson((e as Map).cast<String, dynamic>()))
          .toList();
    }
    if (resp is Map && resp['data'] is List) {
      final List data = resp['data'];
      return data
          .map((e) => CategoryModel.fromJson((e as Map).cast<String, dynamic>()))
          .toList();
    }
    return [];
  }
}


