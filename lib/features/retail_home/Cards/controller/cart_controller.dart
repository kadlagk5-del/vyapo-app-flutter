import 'package:flutter/material.dart';
import 'package:vyapo_app/features/retail_home/Cards/widget/cart_widget.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';

class CartController {
  final List<ProductCard> products = const [
    ProductCard(
      productName: "Barbos Men's Linen Shirt",
      imageUrl:
          "https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400",
      availableColors: [
        AppColors.white,
        AppColors.black,
        AppColors.greyColor,
        AppColors.alreadyaccount,
        AppColors.redColor,
        AppColors.greenColor,
        AppColors.avatarColor,
      ],
      availableSizes: ['M', 'L', 'XL', 'XXL'],
      rating: 4.0,
      reviewCount: 2145,
      price: 8400,
      quantity: 1,
      totalPieces: 24,
    ),
    ProductCard(
      productName:  AppStrings.cottontext,
      imageUrl:
          "https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb?w=400",
      availableColors: [
        AppColors.white,
        AppColors.black,
        AppColors.greyColor,
        AppColors.alreadyaccount,
        AppColors.redColor,
        AppColors.greenColor,
        AppColors.avatarColor,
      ],
      availableSizes: ['M', 'L', 'XL', 'XXL'],
      rating: 3.5,
      reviewCount: 540,
      price: 1200,
      quantity: 2,
      totalPieces: 12,
    ),
    ProductCard(
      productName: "Casual Jeans",
      imageUrl:
          "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400",
      availableColors: [
        AppColors.white,
        AppColors.black,
        AppColors.greyColor,
        AppColors.alreadyaccount,
        AppColors.redColor,
        AppColors.greenColor,
        AppColors.avatarColor,
      ],
      availableSizes: ['M', 'L', 'XL', 'XXL'],
      rating: 4.2,
      reviewCount: 1021,
      price: 2200,
      quantity: 1,
      totalPieces: 15,
    ),
    ProductCard(
      productName: "Sneakers",
      imageUrl:
          "https://images.unsplash.com/photo-1528701800489-20be3c0e49c9?w=400",
      availableColors: [
        AppColors.white,
        AppColors.black,
        AppColors.greyColor,
        AppColors.alreadyaccount,
        AppColors.redColor,
        AppColors.greenColor,
        AppColors.avatarColor,
      ],
      availableSizes: ['M', 'L', 'XL', 'XXL'],
      rating: 4.8,
      reviewCount: 3050,
      price: 4500,
      quantity: 1,
      totalPieces: 8,
    ),
  ];
}
