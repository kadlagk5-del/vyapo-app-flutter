import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

import '../constants/app_strings/local_storage_key_strings.dart';

class ToastServices {
  ToastServices._();

  static OverlayEntry? _currentEntry;

  static void _showOverlay({
    required String message,
    required Color backgroundColor,
    Color textColor = Colors.white,
    Duration duration = const Duration(seconds: 2),
  }) {
    final BuildContext? context =
        LocalStorageKeyStrings.appNavKey.currentContext;
    if (context == null) return;

    _currentEntry?.remove();

    final OverlayState? overlay = Overlay.of(context);
    if (overlay == null) return;

    _currentEntry = OverlayEntry(
      builder: (ctx) => Positioned(
        left: 16,
        right: 16,
        bottom: 32,
        child: _ToastCard(
          message: message,
          backgroundColor: backgroundColor,
          textColor: textColor,
        ),
      ),
    );

    overlay.insert(_currentEntry!);

    Future.delayed(duration, () {
      _currentEntry?.remove();
      _currentEntry = null;
    });
  }

  static void success(String message) {
    _showOverlay(message: message, backgroundColor: const Color(0xFF2E7D32));
  }

  static void error(String message) {
    _showOverlay(message: message, backgroundColor: const Color(0xFFC62828));
  }

  static void warning(String message) {
    _showOverlay(message: message, backgroundColor: const Color(0xFFEF6C00));
  }

  static void info(String message) {
    _showOverlay(message: message, backgroundColor: const Color(0xFF455A64));
  }
}

class _ToastCard extends StatelessWidget {
  const _ToastCard({
    required this.message,
    required this.backgroundColor,
    required this.textColor,
  });

  final String message;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Material(
        color: AppColors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: AppColors.black,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.mediumNormalText.copyWith(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
