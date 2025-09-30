import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';

class BusinessCardWidget extends StatelessWidget {
  final Color? backgroundColor;
  final String? imagePath;
  final String title;
  final String? description;
  final Color? titleColor;
  final Color? descriptionTextColor;
  final VoidCallback? onTap;
  final bool isImageOnRight;

  const BusinessCardWidget({
    Key? key,
    this.backgroundColor,
    this.imagePath,
    required this.title,
    this.description,
    this.titleColor,
    this.descriptionTextColor,
    this.onTap,
    this.isImageOnRight = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: isImageOnRight
              ? _buildRightImageLayout()
              : _buildLeftImageLayout(),
        ),
      ),
    );
  }

  List<Widget> _buildRightImageLayout() {
    return [
      Expanded(
        flex: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.veryLargeHeader.copyWith(color: titleColor ?? Colors.black),
            ),
            12.height,
            if ((description ?? '').isNotEmpty)
              Text(
                description!,
                style: AppTextStyle.mediumHeader
                    .copyWith(color: descriptionTextColor ?? Colors.black54, height: 1.4),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
      ),
      16.width,
      if ((imagePath ?? '').isNotEmpty)
        Expanded(
          flex: 1,
          child: _buildImageContainer(),
        ),
    ];
  }

  List<Widget> _buildLeftImageLayout() {
    return [
      if ((imagePath ?? '').isNotEmpty)
        Expanded(
          flex: 1,
          child: _buildImageContainer(),
        ),
      16.height,
      Expanded(
        flex: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              textAlign: TextAlign.right,
              style: AppTextStyle.veryLargeHeader.copyWith(color: titleColor ?? Colors.black),
            ),
            12.height,
            if ((description ?? '').isNotEmpty)
              Text(
                description!,
                textAlign: TextAlign.right,
                style: AppTextStyle.mediumHeader
                    .copyWith(color: descriptionTextColor ?? Colors.black54, height: 1.4),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
      ),
    ];
  }

  Widget _buildImageContainer() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          imagePath!,
          height: 50,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.white.withOpacity(0.2),
              child: Icon(
                Icons.broken_image,
                size: 40,
                color: Colors.white.withOpacity(0.5),
              ),
            );
          },
        ),
      ),
    );
  }
}
