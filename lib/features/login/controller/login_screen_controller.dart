import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/login/repository/login_repository.dart';
import 'package:vyapo_app/utils/auth_storage_helper.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';
import 'package:vyapo_app/utils/constants/app_strings/regex_strings.dart';
import 'package:vyapo_app/utils/dependency_locator.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/networks/end_point.dart';
import 'package:vyapo_app/utils/networks/network_service.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordObscured = true;
  bool isLoading = false;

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

  Future<void> login() async {
    if (!validateAndProceed()) return;
    final String identifier = emailController.text.trim();

    // Phone OTP flow
    if (RegexStrings.onlyDigits.hasMatch(identifier) && identifier.length == 10) {
      isLoading = true;
      update();
      try {
        final repo = LoginRepository();
        await repo.requestOtp(phone: identifier);
        final context = LocalStorageKeyStrings.appNavKey.currentContext;
        if (context != null) {
          context.push(AppRoutes.otpScreen, extra: {'phone': identifier});
        }
      } catch (e) {
        Get.snackbar('OTP Request Failed', e.toString());
      } finally {
        isLoading = false;
        update();
      }
      return;
    }

    // Email/password flow
    final String password = passwordController.text.trim();
    if (password.isEmpty) {
      Get.snackbar('Validation', 'Password is required');
      return;
    }

    isLoading = true;
    update();
    try {
      final repo = LoginRepository();
      final resp = await repo.login(email: identifier, password: password);
      await AuthStorageHelper.saveLoginResponse(resp);
      final context = LocalStorageKeyStrings.appNavKey.currentContext;
      if (context != null) {
        context.go(AppRoutes.retailHomeScreen);
      }
    } catch (e) {
      Get.snackbar('Login failed', e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }
}
