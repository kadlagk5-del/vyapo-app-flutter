import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vyapo_app/features/login/widget/custom_login_backgrout_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/navigation/app_routes.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/custom_text_field.dart';
import 'package:vyapo_app/utils/constants/app_strings/regex_strings.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  String? fieldError;

  String? _getValidationMessage(String input) {
    final String trimmed = input.trim();
    if (trimmed.isEmpty) {
      return 'Email or mobile number is required.';
    }

    if (trimmed.contains('@')) {
      if (!RegexStrings.emailRegex.hasMatch(trimmed)) {
        return 'Please enter a valid email.';
      }
      if (RegexStrings.hasDoubleComSuffix(trimmed)) {
        return 'Please enter a valid email.';
      }
      return null;
    }

    if (RegexStrings.onlyDigits.hasMatch(trimmed)) {
      if (!RegexStrings.tenDigitMobile.hasMatch(trimmed)) {
        return 'Please enter a valid 10-digit mobile number.';
      }
      if (RegexStrings.allSameDigit.hasMatch(trimmed)) {
        return 'Please enter a valid 10-digit mobile number.';
      }
      if (!RegexStrings.startsWithSixToNine.hasMatch(trimmed)) {
        return 'Please enter a valid 10-digit mobile number.';
      }
      return null;
    }

    return 'Please enter a valid email or 10-digit mobile number.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomLoginBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(flex: 3),
                Text(
                  AppStrings.logintext,
                  style: AppTextStyle.veryLargeHeader.copyWith(
                    fontSize: 48,
                  ),
                ),
                Text(
                  AppStrings.goodToSeeYou,
                  style: AppTextStyle.largeHeader.copyWith(fontSize: 19),
                ),
                100.height,
                Text(
                  AppStrings.enterEmail,
                  style: AppTextStyle.largeHeader.copyWith(
                    fontSize: 19,
                  ),
                ),
                8.height,
                CustomTextField(
                  controller: emailController,
                  hintText: 'Enter email or mobile number',
                  keyboardType: TextInputType.text,
                  fillColor: AppColors.textFormFieldColor,
                  borderRadius: 10,
                  hintStyle: AppTextStyle.smallHeader
                      .copyWith(fontSize: 14, color: AppColors.customBrown),
                  errorText: fieldError,
                  onChanged: (value) {
                    // Normalize to lowercase so capital letters are not retained
                    final String lower = value.toLowerCase();
                    if (value != lower) {
                      emailController.text = lower;
                      emailController.selection = TextSelection.fromPosition(
                        TextPosition(offset: lower.length),
                      );
                      setState(() {
                        fieldError = _getValidationMessage(lower);
                      });
                      return;
                    }

                    // Limit to 10 when user is entering only digits
                    if (RegexStrings.onlyDigits.hasMatch(value) && value.length > 10) {
                      final String trimmed = value.substring(0, 10);
                      emailController.text = trimmed;
                      emailController.selection = TextSelection.fromPosition(
                        TextPosition(offset: trimmed.length),
                      );
                      setState(() {
                        fieldError = _getValidationMessage(trimmed);
                      });
                      return;
                    }
                    setState(() {
                      fieldError = _getValidationMessage(lower);
                    });
                  },
                ),
                const Spacer(flex: 2),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryElevatedButton(
                    buttonColor: AppColors.darkOrangeColor,
                    textColor: AppColors.blackColor,
                    label: AppStrings.next,
                    onPressed: () {
                      final String? msg = _getValidationMessage(emailController.text);
                      setState(() {
                        fieldError = msg;
                      });
                      if (msg == null) {
                        context.push(AppRoutes.otpScreen);
                      }
                    },
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    fontSize: 18,
                  ),
                ),
                const Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
