import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {

  final focusNodes = List.generate(6, (_) => FocusNode());
  final textControllers = List.generate(6, (_) => TextEditingController());

  static const otpFieldKey = "otpField";

  void onChanged(String value, int index) {
    if (value.length == 1 && index < 5) {
      focusNodes[index + 1].requestFocus(); 
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
    update([otpFieldKey]); 
  }

  String getOtp() => textControllers.map((c) => c.text).join();

  void clearOtp() {
    for (var c in textControllers) c.clear();
    focusNodes[0].requestFocus();
    update([otpFieldKey]);
  }

  bool isOtpComplete() => getOtp().length == 6;

  @override
  void onClose() {
    focusNodes.forEach((f) => f.dispose());
    textControllers.forEach((c) => c.dispose());
    super.onClose();
  }
}
