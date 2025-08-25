import 'package:flutter/material.dart';
import 'package:get/get.dart';
<<<<<<< HEAD
import 'package:vyapo_app/features/login/view/otp_screen.dart';
=======
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/login/view/login_screen.dart';
>>>>>>> d17de0512fa9179b518f85e6f6550f3fa4c5b6ac
import 'package:vyapo_app/features/splash/controller/splash_controller.dart';
import 'package:vyapo_app/features/welcomes/controller/slider_controller.dart';
import 'package:vyapo_app/features/welcomes/view/getstarted_screen.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
<<<<<<< HEAD
import '../../features/login/controller/otp_controller.dart';
=======
import '../../features/controller/otp_controller.dart';
import '../../features/login/view/otp_screen.dart';
>>>>>>> d17de0512fa9179b518f85e6f6550f3fa4c5b6ac
import '../../features/splash/view/splash_screen.dart';
import '../constants/app_strings/local_storage_key_strings.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: LocalStorageKeyStrings.appNavKey,
    initialLocation: AppRoutes.loginScreen,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) {
          Get.lazyPut<SplashController>(() => SplashController());
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.welcomeScreen,
        builder: (context, state) {
          Get.lazyPut<SliderController>(() => SliderController());
          return const GetStartScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.loginScreen,
        builder: (context, state) => LoginScreen()
        ,
      ),
      GoRoute(
        path: AppRoutes.otpScreen,
        builder: (context, state) {
          Get.lazyPut<OtpController>(() => OtpController());
          return const OtpScreen();
        },
      ),
    ],
  );
}

CustomTransitionPage<dynamic> hcCustomTransitionPage(Widget widget) {
  return CustomTransitionPage(
    child: widget,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
