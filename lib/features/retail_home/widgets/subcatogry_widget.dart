import 'package:flutter/material.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';


class SubCategoryWidget extends StatefulWidget {
  const SubCategoryWidget({super.key});

  @override
  State<SubCategoryWidget> createState() => _SubCategoryWidgetState();
}

class _SubCategoryWidgetState extends State<SubCategoryWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      height: 300,
      width: 368,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.lightBodyColor,
      ),
      child: Column(
        children: [
          const Row(
          children: [],
          ),
          Flexible(
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisExtent: 140,
              ),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          // context.push(Routes.productDetails);
                        },
                        // child: Image.asset(
                        //   AppImages.vyapoLogo,
                        //   fit: BoxFit.fill,
                        //   height: 142,
                        //   width: 109,
                        // ),
                      ),
                      // const TextWidget(
                      //   text: 'Cotton Solid Slim Fit Casual shirt',
                      //   fontSize: 12,
                      //   fontWeight: FontWeight.bold,
                      // ),
                      // const TextWidget(
                      //   text: '₹ 400',
                      //   fontSize: 17,
                      //   fontWeight: FontWeight.bold,
                      // ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
