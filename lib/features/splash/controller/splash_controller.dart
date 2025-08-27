// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';

class SplashController extends GetxController {
  void navigateToOnboarding(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        context.go(AppRoutes.welcomeScreen);
      });
    });
  }
}
