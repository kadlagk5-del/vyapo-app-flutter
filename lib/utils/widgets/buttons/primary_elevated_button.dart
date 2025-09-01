import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../../constants/app_colors.dart';

class PrimaryElevatedButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? buttonColor;
  final Color? textColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double? width;
  final double? fontSize;
  final TextStyle? textStyle; 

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
  });

  @override
  Widget build(BuildContext context) {
    final effectiveTextColor = textColor ?? AppColors.whiteColor;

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
          ),
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: textStyle ?? AppTextStyle.mediumNormalText.copyWith( 
            color: effectiveTextColor,
            fontSize: fontSize ?? 16,
          ),
        ),
      ),
    );
  }
}