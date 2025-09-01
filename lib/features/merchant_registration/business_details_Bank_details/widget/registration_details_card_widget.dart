import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';

class DocumentUploadCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String supportedFormats;
  final String maxSize;
  final bool isUploaded;
  final String? uploadedImagePath;
  final VoidCallback? onUpload;
  final VoidCallback? onImageTap;
  final Color? cardColor;
  final Color? buttonColor;

  const DocumentUploadCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.supportedFormats,
    required this.maxSize,
    this.isUploaded = false,
    this.uploadedImagePath,
    this.onUpload,
    this.onImageTap,
    this.cardColor,
    this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: cardColor ?? AppColors.peachBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: AppTextStyle.largeHeader.copyWith(
                        fontWeight: FontWeight.w800,
                      )),
                  8.height,
                  Text(subtitle,
                      style: AppTextStyle.mediumHeader.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.blackColor,
                      )),
                  8.height,
                  Text(
                    "${AppStrings.formatText} $supportedFormats, ${AppStrings.maxText} $maxSize" ??
                        "",
                    style: AppTextStyle.mediumNormalText.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                  14.height,
                  Padding(
                    padding: const EdgeInsets.only(right: 60),
                    child: Container(
                      height: 30,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: AppColors.beer,
                          )),
                      child: PrimaryElevatedButton(
                        label: AppStrings.uploadText,
                        borderRadius: 5,
                        buttonColor: AppColors.nextBtnColor,
                        fontSize: 12,
                        onPressed: () => onUpload,
                        textColor: AppColors.black,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 60),
              child: GestureDetector(
                onTap: onImageTap,
                child: Stack(
                  children: [
                    Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.nextBtnColor,
                            style: BorderStyle.solid,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(50),
                          color: AppColors.lightBrownColor,
                        ),
                        child: uploadedImagePath != null &&
                                uploadedImagePath!.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Image.network(
                                  uploadedImagePath!,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.all(30),
                                child: SvgPicture.asset(AppImages.userIcon),
                              )),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.lightBrownColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.nextBtnColor,
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: SvgPicture.asset(
                              AppImages.cameraIcon,
                            ),
                          )),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
