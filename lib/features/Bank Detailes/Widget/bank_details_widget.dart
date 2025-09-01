import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/Bank%20Detailes/Controller/bank_details_controller.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';

class BankDetailsWidget {
  static Widget dropdownField(BankDetailsController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Account Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            isExpanded: true,
            hint: Text(
              'Account Type',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            items: controller.accountTypes.map((String type) {
              return DropdownMenuItem<String>(
                value: type,
                child: Text(
                  type,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              );
            }).toList(),
            value: controller.selectedAccountType.value,
            onChanged: (value) {
              controller.selectedAccountType.value = value!;
            },
            buttonStyleData: const ButtonStyleData(
              padding: EdgeInsets.symmetric(horizontal: 12),
              height: 40,
              width: double.infinity,
            ),
            dropdownStyleData: DropdownStyleData(
              direction:
                  DropdownDirection.left, // 👈 dropdown box right ला उघडेल
              maxHeight: 200,
              width: 200,
            ),
            iconStyleData: IconStyleData(
              icon: SvgPicture.asset(AppImages.vector, height: 10, width: 10),
            ),
          ),
        )                 
      ],
    );
  }

  static Widget textField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3E0),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              filled: true,
              fillColor: const Color(0xFFFFF3E0),
            ),
          ),
        ),
      ],
    );
  }
}
