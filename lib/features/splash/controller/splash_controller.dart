// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../utils/navigation/app_routes.dart';

class SplashController extends GetxController {
  void navigateToOnboarding(BuildContext context) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 1000), () {
        context.go(AppRoutes.welcomeScreen);
      });
    });
  }
}
