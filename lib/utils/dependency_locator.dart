import 'package:get_it/get_it.dart';

import '../core/annotations/do_not_modify_without_approval.dart';
import 'networks/app_interceptor.dart';
import 'networks/end_point.dart';
import 'networks/network_service.dart';

@DoNotModifyWithoutApproval(
  message: 'This code was reviewed by Senior Developer. Any changes require his explicit approval.'
)

GetIt getIt = GetIt.instance;
void initDependencyLocator() {
  getIt
    ..registerLazySingleton<AppInterceptor>(() => AppInterceptor(EndPoint.appBaseUrl!))
    ..registerLazySingleton<NetworkService>(() => NetworkService());
}
