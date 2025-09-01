import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/widget/bank_details_widget.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/widget/business_name_address_widget.dart';

class BusinessDetailsController extends GetxController {
  final PageController pageController = PageController();
  int currentPage = 0;

  final List<Widget> pages = [
    const BankDetailsWidget(),
    BusinessNameAddressWidget()
  ];

  String pageIndicatorId = "pageIndicator";

  void changePage(int index) {
    currentPage = index;
    update([pageIndicatorId]);
  }

  void nextPage() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {}
  }
}
