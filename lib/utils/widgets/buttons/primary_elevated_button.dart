import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../../constants/app_colors.dart';

class PrimaryElevatedButton extends StatelessWidget {
  final dynamic label;
  final VoidCallback? onPressed;
  final Color? buttonColor;
  final Color? textColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? width;
  final double? fontSize;
  final TextStyle? textStyle;
  final BorderSide? borderSide;

  const PrimaryElevatedButton({
    super.key,
    required this.label,
    this.onPressed,
    this.buttonColor,
    this.textColor,
    this.borderRadius,
    this.padding,
    this.height,
    this.width,
    this.fontSize,
    this.textStyle,
    this.borderSide,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextColor = textColor ?? AppColors.whiteColor;

    Widget childWidget;

    if (label is String) {
      childWidget = Text(
        label,
        textAlign: TextAlign.center,
        style: textStyle ??
            AppTextStyle.mediumNormalText.copyWith(
              color: effectiveTextColor,
              fontSize: fontSize ?? 16,
            ),
      );
    } else if (label is Widget) {
      childWidget = DefaultTextStyle(
        style: textStyle ??
            AppTextStyle.mediumNormalText.copyWith(
              color: effectiveTextColor,
              fontSize: fontSize ?? 16,
            ),
        child: label,
      );
    } else {
      throw ArgumentError('label must be either a String or a Widget');
    }

    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor ?? AppColors.primaryColor,
          foregroundColor: effectiveTextColor,
          disabledBackgroundColor: AppColors.disabledBackgroundColor,
          disabledForegroundColor: effectiveTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 4.0),
            side: borderSide ?? BorderSide.none,
          ),
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        ),
        onPressed: onPressed,
        child: childWidget,
      ),
    );
  }
}
