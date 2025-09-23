import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';

import '../../constants/app_strings/local_storage_key_strings.dart';

void showLoadingDialog() {
  final context = LocalStorageKeyStrings.appNavKey.currentContext;
  if (context == null) return;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(
      child: CircularProgressIndicator(
        color: AppColors.nextBtnColor, 
        strokeWidth: 4,
      ),
    ),
  );
}

void hideLoadingDialog() {
  final context = LocalStorageKeyStrings.appNavKey.currentContext;
  if (context != null && Navigator.canPop(context)) {
    Navigator.pop(context);
  }
}
