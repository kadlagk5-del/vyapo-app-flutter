import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/widget/ancount_type_widget.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/widget/bank_details_widget.dart';
import 'package:vyapo_app/features/merchant_registration/business_details_Bank_details/widget/business_name_address_widget.dart';
import 'package:vyapo_app/features/merchant_registration/owner_details/owner_details_screen.dart';
import 'package:vyapo_app/features/merchant_registration/repository/business_repository.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';

class BusinessDetailsController extends GetxController {
  final PageController pageController = PageController();
  int currentPage = 0;
  final List<Widget> pages = [
    const OwnerDetailsScreen(),
    const BusinessNameAddressWidget(),
    const BankDetailsWidget(),
    const AncountTypeWidget(),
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
    }
  }

  List<String> accountTypes = ['Saving', 'Current', 'Salary'];
  String? selectedAccountType;

  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountNameController = TextEditingController();
  TextEditingController ifscController = TextEditingController();

  // Owner details
  final TextEditingController ownerFirstName = TextEditingController();
  final TextEditingController ownerLastName = TextEditingController();
  final TextEditingController ownerEmail = TextEditingController();
  final TextEditingController ownerPhone = TextEditingController();

  // Business basic
  final TextEditingController businessName = TextEditingController();
  final TextEditingController gstin = TextEditingController();

  // Address/contact
  final TextEditingController addressLine1 = TextEditingController();
  final TextEditingController addressLine2 = TextEditingController();
  final TextEditingController pincode = TextEditingController();
  final TextEditingController city = TextEditingController();
  final TextEditingController state = TextEditingController();
  final TextEditingController country = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController website = TextEditingController();
  final TextEditingController instagram = TextEditingController();
  final TextEditingController facebook = TextEditingController();
  final TextEditingController description = TextEditingController();

  // Timing and others
  String officeStartTime = '09:00:00';
  String officeEndTime = '18:00:00';
  List<String> nonWorkingDays = ['Sunday'];
  String ownershipType = 'private';
  String status = 'active';

  // Derived
  bool isSubmitting = false;
  String submitError = '';
  final String submitId = 'business_submit';

  void setSelectedAccountType(String? type) {
    selectedAccountType = type;
    update();
  }

  bool _isValidEmail(String value) {
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.[A-Za-z]{2,}$');
    return regex.hasMatch(value);
  }

  bool _isValidPhone(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    return digits.length >= 10 && digits.length <= 13;
  }

  bool validateAll() {
    // All fields optional per requirement
    return true;
  }

  Future<void> submit() async {
    // All fields optional; do not block submission

    isSubmitting = true;
    submitError = '';
    update([submitId]);

    try {
      final box = GetStorage();
      final userId = (box.read(LocalStorageKeyStrings.loggedInUserId) ?? '').toString();
      final clientId = (box.read(LocalStorageKeyStrings.clientId) ?? '').toString();

      final payload = {
        "business": {
          "name": businessName.text.trim(),
          "description": description.text.trim(),
          "business_type": "", // set from selection flow later
          "ownership_type": ownershipType,
          "legal_name": businessName.text.trim(),
          "gstin": gstin.text.trim(),
          "office_start_time": officeStartTime,
          "office_end_time": officeEndTime,
          "non_working_days": nonWorkingDays,
          "status": status,
          "user_id": userId,
          "client_id": clientId,
          "custom_fields": {"key": "values"}
        },
        "contactInfo": {
          "address": addressLine1.text.trim(),
          "pincode": pincode.text.trim(),
          "city": city.text.trim(),
          "state": state.text.trim(),
          "country": country.text.trim(),
          "phone": phone.text.trim(),
          "email": email.text.trim(),
          "business_website": website.text.trim(),
          "business_instagram": instagram.text.trim(),
          "business_facebook": facebook.text.trim(),
          "logo": "",
          "custom_fields": {"key": "values"},
          "latitude": 0,
          "longitude": 0
        },
        "business_tags": <String>[]
      };

      final repo = BusinessRepository();
      final resp = await repo.createBusiness(payload);
      if (resp != null) {
        _clearAll();
      } else {
        submitError = 'Failed to create business.';
      }
    } catch (_) {
      submitError = 'Failed to create business.';
    } finally {
      isSubmitting = false;
      update([submitId]);
    }
  }

  void _clearAll() {
    businessName.clear();
    description.clear();
    gstin.clear();
    addressLine1.clear();
    addressLine2.clear();
    pincode.clear();
    city.clear();
    state.clear();
    country.clear();
    email.clear();
    phone.clear();
    website.clear();
    instagram.clear();
    facebook.clear();
    accountNumberController.clear();
    accountNameController.clear();
    ifscController.clear();
  }

  @override
  void onClose() {
    ownerFirstName.dispose();
    ownerLastName.dispose();
    ownerEmail.dispose();
    ownerPhone.dispose();
    businessName.dispose();
    gstin.dispose();
    addressLine1.dispose();
    addressLine2.dispose();
    pincode.dispose();
    city.dispose();
    state.dispose();
    country.dispose();
    email.dispose();
    phone.dispose();
    website.dispose();
    instagram.dispose();
    facebook.dispose();
    accountNumberController.dispose();
    accountNameController.dispose();
    ifscController.dispose();
    pageController.dispose();
    super.onClose();
  }
}
