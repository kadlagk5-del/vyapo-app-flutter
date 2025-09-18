import 'package:flutter/material.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/extension/sized_box_extension.dart';
import '../../../utils/themes/app_text_style.dart';

class OrganizationCard extends StatelessWidget {
  final dynamic org;
  final VoidCallback onTap;

  const OrganizationCard({super.key, required this.org, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.otpInputBackgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(60, 193, 193, 193),
              ),
              child: const Icon(
                Icons.business,
                color: Colors.black,
                size: 28,
              ),
            ),
            16.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    org.orgnName,
                    style: AppTextStyle.mediumNormalText.copyWith(
                      color: AppColors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  6.height,
                  Text(
                    org.address,
                    style: AppTextStyle.mediumNormalText.copyWith(
                      color: AppColors.black,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            12.width,
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(60, 199, 198, 198),
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.black,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
