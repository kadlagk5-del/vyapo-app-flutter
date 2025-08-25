// import 'package:get/get.dart';
// import 'package:vyapo_app/utils/toast_services/toast_services.dart';

// class LoginScreenController extends GetxController {
//   static final RegExp _emailRegex = RegExp(
//       r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");

//   static final RegExp _tenDigitMobileRegex = RegExp(r"^\d{10}$");

//   bool validateEmailOrMobile(String input) {
//     final String trimmed = input.trim();
//     if (trimmed.isEmpty) {
//       ToastServices.error('Email or mobile number is required.');
//       return false;
//     }

//     if (trimmed.contains('@')) {
//       if (!_emailRegex.hasMatch(trimmed)) {
//         ToastServices.error('Please enter a valid email.');
//         return false;
//       }
//       return true;
//     }

//     if (!_tenDigitMobileRegex.hasMatch(trimmed)) {
//       ToastServices.error('Please enter a valid 10-digit mobile number.');
//       return false;
//     }

//     return true;
//   }
// }


