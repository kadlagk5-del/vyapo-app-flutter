
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';

class SplashController extends GetxController {
  void navigateToOnboarding(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        final box = GetStorage();
        final bool isLoggedIn = box.read(LocalStorageKeyStrings.isLogin) == true;
        final String clientId = (box.read(LocalStorageKeyStrings.clientId) ?? '').toString();

        if (isLoggedIn && clientId.isNotEmpty) {
          context.go(AppRoutes.retailHomeScreen);
        } else if (isLoggedIn) {
          context.go(AppRoutes.groupScreen);
        } else {
          context.go(AppRoutes.welcomeScreen);
        }
      });
    });
  }
}
