import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/toast_services/toast_services.dart';

class OtpController extends GetxController {
  final focusNodes = List.generate(6, (_) => FocusNode());
  final textControllers = List.generate(6, (_) => TextEditingController());
  static const otpFieldKey = "otpField";
 
  final Set<int> invalidIndexes = {};
  final Set<int> focusedIndexes = {};
 
  @override
  void onInit() {
    super.onInit();
    // Add focus listeners to track which field is focused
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
 
  void validateAndProceed() {
    invalidIndexes.clear();
    for (int i = 0; i < 6; i++) {
      if (textControllers[i].text.isEmpty) {
        invalidIndexes.add(i);
      }
    }
 
    update([otpFieldKey]);
 
    if (invalidIndexes.isNotEmpty) {
      ToastServices.error("Please fill all OTP digits");
      return;
    }
 
    String otp = getOtp();
    print("OTP entered: $otp");
  }
 
  @override
  void onClose() {
    focusNodes.forEach((f) => f.dispose());
    textControllers.forEach((c) => c.dispose());
    super.onClose();
  }
}