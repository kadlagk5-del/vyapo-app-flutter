import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/local_storage_key_strings.dart';

class ToastServices {
  ToastServices._();

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>?
      _currentProgressToast;
  static ValueNotifier<int>? _progressNotifier;
  static ValueNotifier<String>? _progressTitleNotifier;

  static void showToast({
    required String title,
    required String message,
    required Color backgroundColor,
    required Color textColor,
    required Color bubbleColor,
    String? leadingIcon,
    String? trailingIcon,
    Duration duration = const Duration(seconds: 2),
  }) {
    if (LocalStorageKeyStrings.appNavKey.currentContext != null) {
      ScaffoldMessenger.of(LocalStorageKeyStrings.appNavKey.currentContext!)
          .showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 20.0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          backgroundColor: Colors.transparent,
          content: _ToastCard(
            title: title,
            message: message,
            backgroundColor: backgroundColor,
            textColor: textColor,
            leadingIcon: leadingIcon,
            trailingIcon: trailingIcon,
            bubbleColor: bubbleColor,
          ),
          duration: duration,
        ),
      );
    }
  }

  static void success(String title, String message) {
    showToast(
      title: title,
      message: message,
      backgroundColor: AppColors.greenAccentColor,
      textColor: AppColors.whiteColor,
      leadingIcon: AppImages.check3Icon,
      trailingIcon: AppImages.bellIcon,
      bubbleColor: AppColors.backgroundColor,
    );
  }

  static void error(String title, String message) {
    showToast(
      title: title,
      message: message,
      backgroundColor: AppColors.pinkColor,
      textColor: AppColors.whiteColor,
      leadingIcon: AppImages.backArrowIcon,
      trailingIcon: AppImages.bellIcon,
      bubbleColor: AppColors.backgroundColor,
    );
  }

  static void warning(String title, String message) {
    showToast(
      title: title,
      message: message,
      backgroundColor: AppColors.beer,
      textColor: AppColors.whiteColor,
      leadingIcon: AppImages.backArrowIcon,
      trailingIcon: AppImages.bellIcon,
      bubbleColor: AppColors.backgroundColor,
    );
  }

  static void message(String title, String message) {
    showToast(
      title: title,
      message: message,
      backgroundColor: AppColors.beer,
      textColor: AppColors.whiteColor,
      leadingIcon: AppImages.backArrowIcon,
      trailingIcon: AppImages.bellIcon,
      bubbleColor: AppColors.backgroundColor,
    );
  }

  static void info(String title, String message) {
    showToast(
      title: title,
      message: message,
      backgroundColor: AppColors.beer,
      textColor: AppColors.whiteColor,
      leadingIcon: AppImages.backArrowIcon,
      trailingIcon: AppImages.bellIcon,
      bubbleColor: AppColors.backgroundColor,
    );
  }

  // Improved progress toast methods for download functionality
  static void showProgress(String message) {
    showProgressWithPercentage(message, 0);
  }

  static void updateProgress(String message) {
    final RegExp percentageRegex = RegExp(r'(\d+)%');
    final Match? match = percentageRegex.firstMatch(message);

    if (match != null) {
      final int percentage = int.parse(match.group(1)!);
      final String title = message.replaceAll(percentageRegex, '').trim();
      updateProgressWithPercentage(
          title.isEmpty ? 'Downloading' : title, percentage);
    } else {
      updateProgressWithPercentage('Downloading', 0);
    }
  }

  static void dismissProgress() {
    if (_currentProgressToast != null) {
      try {
        ScaffoldMessenger.of(
          LocalStorageKeyStrings.appNavKey.currentContext!,
        ).hideCurrentSnackBar();
        _currentProgressToast!.closed.then((_) {
          _disposeNotifiers();
        });
      } catch (e) {
        _disposeNotifiers();
      }
      _currentProgressToast = null;
    } else {
      _disposeNotifiers();
    }
  }

  // Helper method to safely dispose notifiers
  static void _disposeNotifiers() {
    try {
      _progressNotifier?.dispose();
    } catch (e) {
      // Ignore disposal errors
    }
    _progressNotifier = null;

    try {
      _progressTitleNotifier?.dispose();
    } catch (e) {
      // Ignore disposal errors
    }
    _progressTitleNotifier = null;
  }

  // Enhanced progress toast with determinate progress and smooth updates
  // Enhanced progress toast with determinate progress and smooth updates
  static void showProgressWithPercentage(String title, int percentage) {
    if (LocalStorageKeyStrings.appNavKey.currentContext != null) {
      // Initialize notifiers if not already done
      _progressNotifier ??= ValueNotifier<int>(0);
      _progressTitleNotifier ??= ValueNotifier<String>(title);

      // Update values
      _progressNotifier!.value = percentage.clamp(0, 100);
      _progressTitleNotifier!.value = title;

      // Only create new toast if one doesn't exist
      _currentProgressToast ??= ScaffoldMessenger.of(
        LocalStorageKeyStrings.appNavKey.currentContext!,
      ).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 20.0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          backgroundColor: Colors.transparent,
          duration: const Duration(days: 1),
          content: ValueListenableBuilder<int>(
            valueListenable: _progressNotifier!,
            builder: (context, progress, child) {
              return ValueListenableBuilder<String>(
                valueListenable: _progressTitleNotifier!,
                builder: (context, currentTitle, child) {
                  return _ToastCard(
                    backgroundColor: AppColors.beer,
                    textColor: AppColors.whiteColor,
                    leadingIcon: AppImages.backArrowIcon,
                    trailingIcon: AppImages.bellIcon,
                    bubbleColor: AppColors.backgroundColor,
                    title: currentTitle,
                    message:
                        progress == 100 ? 'Completing...' : 'Please wait...',
                    // Pass progress data as custom content
                    customContent: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                currentTitle,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '$progress%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: progress / 100,
                          backgroundColor: Colors.white.withOpacity(0.2),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.white),
                          minHeight: 4,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          progress == 100 ? 'Completing...' : 'Please wait...',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      );
    }
  }

  // Method to update existing progress toast without recreating it
  static void updateProgressWithPercentage(String title, int percentage) {
    if (_progressNotifier != null && _progressTitleNotifier != null) {
      // Check if notifiers are not disposed before updating
      try {
        _progressNotifier!.value = percentage.clamp(0, 100);
        _progressTitleNotifier!.value = title;
      } catch (e) {
        // If notifiers are disposed, create new ones
        showProgressWithPercentage(title, percentage);
      }
    } else {
      // If no progress toast exists, create one
      showProgressWithPercentage(title, percentage);
    }
  }

  // Helper method to dismiss all toasts
  static void dismissAll() {
    if (LocalStorageKeyStrings.appNavKey.currentContext != null) {
      try {
        ScaffoldMessenger.of(
          LocalStorageKeyStrings.appNavKey.currentContext!,
        ).clearSnackBars();
      } catch (e) {
        // Handle any errors when clearing snackbars
      }
    }

    _currentProgressToast = null;
    _disposeNotifiers();
  }
}

class _ToastCard extends StatelessWidget {
  const _ToastCard({
    required this.title,
    required this.message,
    required this.backgroundColor,
    required this.textColor,
    required this.bubbleColor,
    this.leadingIcon,
    this.trailingIcon,
    this.customContent,
  });

  final String title;
  final String message;
  final Color backgroundColor;
  final Color textColor;
  final Color bubbleColor;
  final String? leadingIcon;
  final String? trailingIcon;
  final Widget? customContent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leadingIcon != null) ...[
            _IconAsset(path: leadingIcon!, width: 20, height: 20),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: customContent ??
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      message,
                      style: TextStyle(
                        color: textColor.withOpacity(0.9),
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
          ),
          if (trailingIcon != null) ...[
            const SizedBox(width: 8),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: bubbleColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: _IconAsset(path: trailingIcon!, width: 10, height: 10),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _IconAsset extends StatelessWidget {
  const _IconAsset({required this.path, this.width, this.height});
  final String path;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final bool isSvg = path.toLowerCase().endsWith('.svg');
    if (isSvg) {
      return SvgPicture.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.contain,
      );
    }
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.contain,
    );
  }
}
