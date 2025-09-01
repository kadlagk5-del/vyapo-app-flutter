import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BankDetailsController extends GetxController {
  // Dropdown selected value
  var selectedAccountType = RxnString();

  // TextEditingControllers
  final accountNumberController = TextEditingController();
  final accountNameController = TextEditingController();
  final ifscCodeController = TextEditingController();

  // Account type list
  final List<String> accountTypes = [
    'Current',
    'Savings',
    'Fixed Deposit',
  ];

  // Validation
  bool validateFields(BuildContext context) {
    if (selectedAccountType.value == null) {
      _showSnack(context, 'Please select an account type');
      return false;
    }
    if (accountNumberController.text.isEmpty) {
      _showSnack(context, 'Please enter account number');
      return false;
    }
    if (accountNameController.text.isEmpty) {
      _showSnack(context, 'Please enter account name');
      return false;
    }
    if (ifscCodeController.text.isEmpty) {
      _showSnack(context, 'Please enter IFSC code');
      return false;
    }
    return true;
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void handleNext(BuildContext context) {
    if (!validateFields(context)) return;

    print('Account Type: ${selectedAccountType.value}');
    print('Account Number: ${accountNumberController.text}');
    print('Account Name: ${accountNameController.text}');
    print('IFSC Code: ${ifscCodeController.text}');

    Navigator.pushNamed(context, '/next-screen');
  }

  @override
  void onClose() {
    accountNumberController.dispose();
    accountNameController.dispose();
    ifscCodeController.dispose();
    super.onClose();
  }
}
