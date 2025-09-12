import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class OtpTextField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isInvalid;
  final Function(String) onChanged;

  const OtpTextField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isInvalid,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    bool isFocused = focusNode.hasFocus;

    final screenWidth = MediaQuery.of(context).size.width;
    final size = screenWidth * 0.12;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.otpInputBackgroundColor,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: isInvalid
              ? AppColors.redSnackColor
              : (isFocused
                  ? AppColors.buttonColor
                  : AppColors.otpInputBackgroundColor),
          width: 2,
        ),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        cursorColor: AppColors.buttonColor,
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.center,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        keyboardType: TextInputType.number,
        maxLength: 1,
        obscureText: true,
        obscuringCharacter: '●',
        style: AppTextStyle.mediumNormalText.copyWith(
          color: AppColors.buttonColor,
          fontSize: screenWidth * 0.055,
          fontWeight: FontWeight.w400,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
          isCollapsed: true,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
