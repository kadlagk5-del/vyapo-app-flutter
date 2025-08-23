import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import '../../features/login/view/otp_screen.dart';
import '../../features/splash/view/splash_screen.dart';
import '../constants/app_strings/local_storage_key_strings.dart';

class AppRouter {
  // Define routes
  static final GoRouter router = GoRouter(
    navigatorKey: LocalStorageKeyStrings.appNavKey,
    initialLocation: AppRoutes.loginScreen,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ), 
      GoRoute(
        path: AppRoutes.loginScreen,
        builder: (context, state) => OtpScreen(),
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
