import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_strings/regex_strings.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordObscured = true;

  String? fieldError;

  String? _getValidationMessage(String input) {
    final String trimmed = input.trim();
    if (trimmed.isEmpty) {
      return 'Email or mobile number is required.';
    }

    if (trimmed.contains('@')) {
      if (!RegexStrings.emailRegex.hasMatch(trimmed)) {
        return 'Please enter a valid email.';
      }
      if (RegexStrings.hasDoubleComSuffix(trimmed)) {
        return 'Please enter a valid email.';
      }
      return null;
    }

    if (RegexStrings.onlyDigits.hasMatch(trimmed)) {
      if (!RegexStrings.tenDigitMobile.hasMatch(trimmed)) {
        return 'Please enter a valid 10-digit mobile number.';
      }
      if (RegexStrings.allSameDigit.hasMatch(trimmed)) {
        return 'Please enter a valid 10-digit mobile number.';
      }
      if (!RegexStrings.startsWithSixToNine.hasMatch(trimmed)) {
        return 'Please enter a valid 10-digit mobile number.';
      }
      return null;
    }

    return 'Please enter a valid email or 10-digit mobile number.';
  }

  void onChanged(String value) {
    final String lower = value.toLowerCase();

    if (value != lower) {
      emailController.text = lower;
      emailController.selection =
          TextSelection.fromPosition(TextPosition(offset: lower.length));
      fieldError = _getValidationMessage(lower);
      update();
      return;
    }

    if (RegexStrings.onlyDigits.hasMatch(value) && value.length > 10) {
      final String trimmed = value.substring(0, 10);
      emailController.text = trimmed;
      emailController.selection =
          TextSelection.fromPosition(TextPosition(offset: trimmed.length));
      fieldError = _getValidationMessage(trimmed);
      update();
      return;
    }

    fieldError = _getValidationMessage(lower);
    update();
  }

  void togglePasswordVisibility() {
    isPasswordObscured = !isPasswordObscured;
    update();
  }

  bool get isValidEmailEntered {
    final String input = emailController.text.trim();
    return input.contains('@') && _getValidationMessage(input) == null;
  }

  bool validateAndProceed() {
    final String? msg = _getValidationMessage(emailController.text);
    fieldError = msg;
    update();
    return msg == null;
  }
}
