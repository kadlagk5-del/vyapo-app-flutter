import 'package:flutter/material.dart';

import '../constants/app_strings/local_storage_key_strings.dart';

class ToastServices {
  ToastServices._(); 

  static void showToast({
    required String message,
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    Duration duration = const Duration(seconds: 2),
  }) {
    final context = LocalStorageKeyStrings.appNavKey.currentContext;

    if (context != null) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: TextStyle(color: textColor),
          ),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          duration: duration,
        ),
      );
    }
  }

  static void success(String message) {
    showToast(message: message, backgroundColor: Colors.green);
  }

  static void error(String message) {
    showToast(message: message, backgroundColor: Colors.red);
  }

  static void warning(String message) {
    showToast(message: message, backgroundColor: Colors.orange);
  }

  static void info(String message) {
    showToast(message: message, backgroundColor: Colors.blueGrey);
  }
}
