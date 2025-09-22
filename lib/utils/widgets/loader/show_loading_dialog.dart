// Function to show a loading dialog
import 'package:flutter/material.dart';

import '../../constants/app_strings/local_storage_key_strings.dart';
import 'app_lottie_loader.dart';

void showLoadingDialog() {
  final context = LocalStorageKeyStrings.appNavKey.currentContext;
  if (context != null) {
    showDialog(
        context: context,
        barrierDismissible: false, // Prevent dismissing by tapping outside
        builder: (BuildContext context) {
          return const Center(child: AppLottieLoader());
        });
  }
}

void hideLoadingDialog() {
  final context = LocalStorageKeyStrings.appNavKey.currentContext;
  if (context != null && Navigator.canPop(context)) {
    Navigator.pop(context);
  }
}
