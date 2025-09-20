import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/login/repository/login_repository.dart';
import 'package:vyapo_app/utils/auth_storage_helper.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/toast_services/toast_services.dart';
import 'package:vyapo_app/utils/widgets/loader/show_loading_dialog.dart';

class OtpController extends GetxController {
  final focusNodes = List.generate(6, (_) => FocusNode());
  final textControllers = List.generate(6, (_) => TextEditingController());
  static const otpFieldKey = "otpField";
  String? phone;

  final Set<int> invalidIndexes = {};
  final Set<int> focusedIndexes = {};

  @override
  void onInit() {
    super.onInit();
    for (int i = 0; i < focusNodes.length; i++) {
      focusNodes[i].addListener(() {
        _onFocusChange(i);
      });
    }
  }

  void _onFocusChange(int index) {
    if (focusNodes[index].hasFocus) {
      focusedIndexes.add(index);
    } else {
      focusedIndexes.remove(index);
    }
    update([otpFieldKey]);
  }

  void onChanged(String value, int index) {
    if (value.length == 1 && index < 5) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
    if (invalidIndexes.contains(index) && value.isNotEmpty) {
      invalidIndexes.remove(index);
    }
    update([otpFieldKey]);
  }

  String getOtp() => textControllers.map((c) => c.text).join();

  void clearOtp() {
    for (var c in textControllers) c.clear();
    focusNodes[0].requestFocus();
    invalidIndexes.clear();
    focusedIndexes.clear();
    update([otpFieldKey]);
  }

  bool isOtpComplete() => textControllers.every((c) => c.text.isNotEmpty);

  bool validateAndProceed() {
    invalidIndexes.clear();
    for (int i = 0; i < 6; i++) {
      if (textControllers[i].text.isEmpty) {
        invalidIndexes.add(i);
      }
    }

    update([otpFieldKey]);

    if (invalidIndexes.isNotEmpty) {
      ToastServices.error("Please fill all OTP digits");
      return false;
    }

    String otp = getOtp();
    _verifyOtp(otp);
    return true;
  }

  Future<void> _verifyOtp(String otp) async {
    if (phone == null || phone!.isEmpty) {
      ToastServices.error('Phone number missing');
      return;
    }
    try {
      showLoadingDialog();
      final repo = LoginRepository();
      final resp = await repo.verifyOtp(phone: phone!, otp: otp);
      await AuthStorageHelper.saveLoginResponse(resp);
      
      // Wait a moment to ensure authentication is fully set up
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Hide loading dialog before navigation
      hideLoadingDialog();
      
      // Wait a bit more to ensure dialog is closed
      await Future.delayed(const Duration(milliseconds: 100));
      
      final navContext = LocalStorageKeyStrings.appNavKey.currentContext;
      if (navContext != null) {
        navContext.go(AppRoutes.groupScreen);
      }
    } catch (e) {
      hideLoadingDialog();
      ToastServices.error('OTP verification failed');
    }
  }

  @override
  void onClose() {
    focusNodes.forEach((f) => f.dispose());
    textControllers.forEach((c) => c.dispose());
    super.onClose();
  }
}