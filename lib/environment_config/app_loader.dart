import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';

import '../utils/constants/app_colors.dart';
import '../utils/dependency_locator.dart';
import '../utils/navigation/route_manager.dart';
import '../utils/no_thumbscroll_behavior.dart';
import 'environment_config.dart';

class AppLoader {
  void loadApp(String path) async {
    await dotEnv.load(fileName: path);
    await GetStorage.init();
    WidgetsFlutterBinding.ensureInitialized();
    await _preInit();
    runApp(const MyApp());
  }
}

Future<void> _preInit() async {
  initDependencyLocator();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppColors.transparent,
  ));
  await getIt.allReady();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light, 
        statusBarBrightness: Brightness.dark,      
      ),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        scrollBehavior: NoThumbScrollBehavior().copyWith(scrollbars: false),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(1.0),
            ),
            child: child!,
          );
        },
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
          useMaterial3: true,
          splashColor: AppColors.transparent,
          highlightColor: AppColors.transparent,
          appBarTheme: const AppBarTheme(
            surfaceTintColor: AppColors.transparent,
            scrolledUnderElevation: 0,
            elevation: 0,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(elevation: 8.0),
          scaffoldBackgroundColor: AppColors.backgroundColor,
          bottomSheetTheme: const BottomSheetThemeData(
            surfaceTintColor: AppColors.white,
            backgroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(26.0),
              ),
            ),
          ),
        ),
        routerDelegate: AppRouter.router.routerDelegate,
        routeInformationParser: AppRouter.router.routeInformationParser,
        routeInformationProvider: AppRouter.router.routeInformationProvider,
      ),
    );
  }
}