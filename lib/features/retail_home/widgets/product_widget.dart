// ignore_for_file: file_names

import 'package:flutter/material.dart';

import 'package:vyapo_app/utils/constants/app_colors.dart';


class ProductWidget extends StatefulWidget {
  const ProductWidget({super.key});

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  double rating = 3.5;
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      height: 270,
      width: 368,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.lightBodyColor,
      ),
      child: Column(
        children: [
         
          Expanded(
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisExtent: 180,
                crossAxisSpacing: 1,
              ),
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    const Positioned(
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30),
                          topLeft: Radius.circular(30),
                          bottomRight: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                        // child: Image.asset(
                        //   AppImages.offerImage,
                        //   height: 120,
                        //   width: 150,
                        //   fit: BoxFit.fitWidth,
                        // ),
                      ),
                    ),
                    Positioned(
                      top: 90,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          ),
                        ),
                       
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
