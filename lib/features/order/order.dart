// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:vyapo_app/utils/constants/app_colors.dart';
// import 'package:vyapo_app/utils/constants/app_images.dart';
// import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
// import 'package:vyapo_app/utils/themes/app_text_style.dart';

// class ProductCard extends StatelessWidget {
//   final String deliveryDate;
//   final String productName;
//   final double rating;
//   final bool hasReview;
//   final String productImage;

//   const ProductCard({
//     Key? key,
//     required this.deliveryDate,
//     required this.productName,
//     required this.rating,
//     required this.hasReview,
//     required this.productImage,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20, right: 20),
//       child: Container(
//         height: 130,
//         margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: AppColors.softWhite,
//           // borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.grayColor.withOpacity(0.1),
//               spreadRadius: 1,
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 80,
//               height: 80,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 color: AppColors.greyColor,
//               ),
//               child: ClipRRect(
//                 // borderRadius: BorderRadius.circular(8),
//                 child: Image.asset(
//                   productImage,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: AppColors.greyColor,
//                       child: const Icon(
//                         Icons.image,
//                         color: AppColors.greyColor,
//                         size: 40,
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//             16.width,
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Delivered on $deliveryDate',
//                     style: AppTextStyle.mediumNormalText.copyWith(
//                       fontSize: 12,
//                       color: AppColors.greyColor,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   4.height,
//                   Text(
//                     productName,
//                     style: AppTextStyle.largeHeader.copyWith(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.black,
//                     ),
//                   ),
//                   8.height,
//                   Row(
//                     children: [
//                       ...List.generate(5, (starIndex) {
//                         return Icon(
//                           starIndex < rating ? Icons.star : Icons.star_border,
//                           color: AppColors.beer,
//                           size: 16,
//                         );
//                       }),
//                       8.width,
//                       Text(
//                         rating.toString(),
//                         style: AppTextStyle.mediumNormalText.copyWith(
//                           fontSize: 12,
//                           color: AppColors.greyColor,
//                         ),
//                       ),
//                     ],
//                   ),
//                   8.height,
//                   Text(
//                     hasReview ? 'Write a Review' : 'Rate this product now',
//                     style: AppTextStyle.mediumNormalText.copyWith(
//                       fontSize: 12,
//                       color: AppColors.beer,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SvgPicture.asset(
//               AppImages.rightarrow,
//               height: 20,
//               width: 20,
//               color: AppColors.black,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
