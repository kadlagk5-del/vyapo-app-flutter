import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/group/controller/group_controller.dart';
import 'package:vyapo_app/features/group/view/group_screen.dart';
import 'package:vyapo_app/features/login/controller/login_screen_controller.dart';
import 'package:vyapo_app/features/login/view/otp_screen.dart';
import 'package:vyapo_app/features/merchant_registration/business_category/controller/business_category_controller.dart';
import 'package:vyapo_app/features/merchant_registration/business_category/view/select_business_ctegory_screen.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/controller/business_details_controller.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/view/business_details_screen.dart';
import 'package:vyapo_app/features/merchant_registration/owner_details/owner_details_screen.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/controller/business_type_controller.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/view/select_business_type_screen.dart';
import 'package:vyapo_app/features/login/view/login_screen.dart';
import 'package:vyapo_app/features/merchant_registration/select_business/view/wholesale_welcome_screen.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/Controller/store_category_controller.dart';
import 'package:vyapo_app/features/merchant_registration/select_store_category/view/select_store_category.dart';
import 'package:vyapo_app/features/order/controller/order_bottom_controller.dart';
import 'package:vyapo_app/features/order/order.dart';
import 'package:vyapo_app/features/order/view/oreder_screen.dart';
import 'package:vyapo_app/features/retail_home/Cards/controller/cart_controller.dart';
import 'package:vyapo_app/features/retail_home/Cards/view/cart_screen.dart';
import 'package:vyapo_app/features/retail_home/Wishlisted%20Produts/view/product_grid_screen.dart';

import 'package:vyapo_app/features/retail_home/controller/bottom_navigation_controller.dart';
import 'package:vyapo_app/features/retail_home/controller/rating_controller.dart';
import 'package:vyapo_app/features/retail_home/view/retail_home_screen.dart';
import 'package:vyapo_app/features/splash/controller/splash_controller.dart';
import 'package:vyapo_app/features/retail/controller/slider_controller.dart';
import 'package:vyapo_app/features/retail/view/getstarted_screen.dart';
import 'package:vyapo_app/features/store__list/controller/store_controller.dart';
import 'package:vyapo_app/features/store_details/controller/store_details_controller.dart';
import 'package:vyapo_app/features/store_details/view/store_details_screen.dart';
import 'package:vyapo_app/features/thank%20you/view/thank_you_screen.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import '../../features/Profile/controller/profile_controller.dart';
import '../../features/Profile/view/profile_screen.dart';
import '../../features/login/controller/otp_controller.dart';
import '../../features/splash/view/splash_screen.dart';
import '../../features/store__list/view/store_listing_page.dart';
import '../constants/app_strings/local_storage_key_strings.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: LocalStorageKeyStrings.appNavKey,
    initialLocation: AppRoutes.splash,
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
        builder: (context, state) {
          Get.lazyPut<LoginController>(() => LoginController());
          return LoginScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.groupScreen,
        builder: (context, state) {
          Get.lazyPut<GroupController>(() => GroupController());
          return GroupScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.storeDetailsScreen,
        builder: (context, state) {
          Get.lazyPut<BottomNavigationController>(
              () => BottomNavigationController());
          Get.lazyPut<StoreDetailsController>(() => StoreDetailsController());
          return const StoreDetailsScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.otpScreen,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final String? phone = extra != null ? extra['phone'] as String? : null;
          return OtpScreen(phone: phone);
        },
      ),
      GoRoute(
        path: AppRoutes.retailHomeScreen,
        builder: (context, state) {
          Get.lazyPut<BottomNavigationController>(
              () => BottomNavigationController());
          Get.lazyPut<SliderController>(() => SliderController());
          Get.lazyPut<RetailHomeController>(() => RetailHomeController());
          return const RetailHomeScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.selectBusinessTypeScreen,
        builder: (context, state) {
          Get.lazyPut<BusinessTypeController>(() => BusinessTypeController());
          return const SelectBusinessTypeScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.selectStoreCategory,
        builder: (context, state) {
          Get.lazyPut<StoreCategoryController>(() => StoreCategoryController());
          return StoreCategoryScreen();
        },
      ),
      GoRoute(
          path: AppRoutes.wholesaleWelcomeScreen,
          builder: (context, state) => const WholesaleWelcomeScreen()),
      GoRoute(
          path: AppRoutes.storelistScreen,
          builder: (context, state) => const StoreListingPage()),
      GoRoute(
        path: AppRoutes.orderHistoryScreen,
        builder: (context, state) {
          Get.lazyPut<OrderHistoryController>(() => OrderHistoryController());
          return const OrderHistoryScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.cartscreen,
        builder: (context, state) {
          if (!Get.isRegistered<BottomNavigationController>()) {
            Get.lazyPut<BottomNavigationController>(
                () => BottomNavigationController());
          }
          Get.lazyPut<CartController>(() => CartController());
          return const CartScreen();
        },
      ),
      GoRoute(
          path: AppRoutes.productGridScreen,
          builder: (context, state) {
            if (!Get.isRegistered<BottomNavigationController>()) {
              Get.lazyPut<BottomNavigationController>(
                  () => BottomNavigationController());
            }
            return const ProductGridScreen();
          }),
      GoRoute(
          path: AppRoutes.thankyouscreen,
          builder: (context, state) => const ThankYouScreen()),
      GoRoute(
        path: AppRoutes.ownerDetailsScreen,
        builder: (context, state) {
          Get.lazyPut<SliderController>(() => SliderController());
          return const OwnerDetailsScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.selectBusinessCtegoryScreen,
        builder: (context, state) {
          Get.lazyPut<BusinessCategoryController>(
              () => BusinessCategoryController());
          return const SelectBusinessCategoryScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.selectStoreCategory,
        builder: (context, state) {
          Get.lazyPut<StoreCategoryController>(() => StoreCategoryController());
          return StoreCategoryScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.ownerDetailsScreen,
        builder: (context, state) {
          Get.lazyPut<SliderController>(() => SliderController());
          return const OwnerDetailsScreen();
        },
      ),
      GoRoute(
          path: AppRoutes.wholesaleWelcomeScreen,
          builder: (context, state) {
            return const WholesaleWelcomeScreen();
          }),
      GoRoute(
        path: AppRoutes.bankDetailsScreen,
        builder: (context, state) {
          Get.lazyPut<BusinessDetailsController>(
              () => BusinessDetailsController());
          return const BusinessDetailsPage();
        },
      ),
      GoRoute(
        path: AppRoutes.storeDetailsScreen,
        builder: (context, state) {
          Get.lazyPut<StoreController>(() => StoreController());
          return const StoreDetailsScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.profileScreen,
        builder: (context, state) {
          Get.lazyPut<ProfileController>(() => ProfileController());
          return ProfileScreen();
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
