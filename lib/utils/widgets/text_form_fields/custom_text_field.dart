import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../themes/app_text_style.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;
  final double borderRadius;
  final Color fillColor;
  final TextStyle? hintStyle;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final String? errorText;
  final Color? cursorColor;
  final InputDecoration? decoration;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.borderRadius = 12,
    this.fillColor = AppColors.white,
    this.hintStyle,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.errorText,
    this.cursorColor,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final InputDecoration baseDecoration = InputDecoration(
      hintText: hintText,
      hintStyle: hintStyle ??
          AppTextStyle.mediumNormalText.copyWith(
            color: AppColors.hintTextColor,
          ),
      filled: true,
      fillColor: fillColor,
      suffixIcon: suffixIcon,
      errorText: errorText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: BorderSide.none,
      ),
    );

    return TextField(
      controller: controller,
      obscureText: obscureText,
      onChanged: onChanged,
      cursorColor: cursorColor,
      decoration: baseDecoration.copyWith(
        // If a custom decoration is provided, overlay its fields
        prefixIcon: decoration?.prefixIcon ?? baseDecoration.prefixIcon,
        suffixIcon: decoration?.suffixIcon ?? baseDecoration.suffixIcon,
        enabledBorder: decoration?.enabledBorder ?? baseDecoration.enabledBorder,
        focusedBorder: decoration?.focusedBorder ?? baseDecoration.focusedBorder,
        border: decoration?.border ?? baseDecoration.border,
        contentPadding: decoration?.contentPadding ?? baseDecoration.contentPadding,
      ),
    );
  }
}
