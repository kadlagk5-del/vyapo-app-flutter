import 'package:flutter/material.dart';
import 'package:vyapo_app/features/common/common_ui.dart';
import 'package:vyapo_app/features/retail_home/widgets/custom_appbar_widget.dart';
import 'package:vyapo_app/utils/widgets/bottom_navigation_widget.dart';
import 'package:vyapo_app/utils/widgets/custom_drawar_widget.dart';

class RetailHomeScreen extends StatefulWidget {
  const RetailHomeScreen({super.key});

  @override
  State<RetailHomeScreen> createState() => _RetailHomeScreenState();
}

class _RetailHomeScreenState extends State<RetailHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Scaffold(
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(kToolbarHeight),
              child: AppBarWidget()),
          drawer: DrawerWidget(),
          bottomNavigationBar: const BottomNavigationWidget(),
          body: const CommonUIWidget()),
    );
  }
}
