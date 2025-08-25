import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';

class BusinessCardWidget extends StatelessWidget {
  final Color backgroundColor;
  final String imagePath;
  final String title;
  final String description;
  final Color titleColor;
  final Color descriptionTextColor;
  final VoidCallback? onTap;
  final bool isImageOnRight;

  const BusinessCardWidget({
    Key? key,
    required this.backgroundColor,
    required this.imagePath,
    required this.title,
    required this.description,
    this.titleColor = Colors.white,
    this.descriptionTextColor = Colors.white70,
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
          color: backgroundColor,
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
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: descriptionTextColor,
                height: 1.4,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      16.width,
      Expanded(
        flex: 1,
        child: _buildImageContainer(),
      ),
    ];
  }

  List<Widget> _buildLeftImageLayout() {
    return [
      Expanded(
        flex: 1,
        child: _buildImageContainer(),
      ),
      const SizedBox(width: 16),
      Expanded(
        flex: 2,
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.end, 
          children: [
            Text(
              title,
              textAlign: TextAlign.right, 
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 14,
                color: descriptionTextColor,
                height: 1.4,
              ),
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
          imagePath,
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
