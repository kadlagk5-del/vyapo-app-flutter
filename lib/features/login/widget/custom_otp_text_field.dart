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
    Key? key,
    required this.controller,
    required this.focusNode,
    required this.isInvalid,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isFocused = focusNode.hasFocus;

    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: AppColors.otpInputBackgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isInvalid
              ? AppColors.redSnackColor
              : (isFocused ? AppColors.buttonColor : AppColors.otpInputBackgroundColor),
          width: 2,
        ),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        keyboardType: TextInputType.number,
        maxLength: 1,
        obscureText: true,
        obscuringCharacter: '●',
        style: AppTextStyle.mediumNormalText.copyWith(          color: AppColors.buttonColor,
),
       
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: '',
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
