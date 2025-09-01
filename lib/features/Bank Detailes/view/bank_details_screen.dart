import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/Bank%20Detailes/Controller/bank_details_controller.dart';
import 'package:vyapo_app/features/Bank%20Detailes/Widget/bank_details_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class BusinessDetailsScreen extends StatelessWidget {
  BusinessDetailsScreen({super.key});

  final BankDetailsController controller = Get.put(BankDetailsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SvgPicture.asset(AppImages.backArrowIcon),
                ),
                20.height,
                PrimaryElevatedButton(
                  buttonColor: AppColors.lightButtonColor,
                  textColor: Colors.orange,
                  height: 25,
                  label: "Skip",
                  fontSize: 16,
                  borderRadius: 8,
                  onPressed: () {},
                )
              ],
            ),

            const Text(
              '  Business Details',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bank details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Dropdown
                      BankDetailsWidget.dropdownField(controller),
                      const SizedBox(height: 16),

                      // Fields
                      BankDetailsWidget.textField(
                        label: 'Account Number',
                        hint: 'Enter Your Bank Account Number',
                        controller: controller.accountNumberController,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),

                      BankDetailsWidget.textField(
                        label: 'Account Name',
                        hint: 'Enter Your Bank Account Name',
                        controller: controller.accountNameController,
                      ),
                      const SizedBox(height: 16),

                      BankDetailsWidget.textField(
                        label: 'IFSC Code',
                        hint: 'Enter Your IFSC Code',
                        controller: controller.ifscCodeController,
                        textCapitalization: TextCapitalization.characters,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Page Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(7, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: index < 4 ? 12 : 8,
                  height: 10,
                  decoration: BoxDecoration(
                    color: index < 4 ? Colors.orange : Colors.grey[300],
                    borderRadius: BorderRadius.circular(9),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            // Next Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => controller.handleNext(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
