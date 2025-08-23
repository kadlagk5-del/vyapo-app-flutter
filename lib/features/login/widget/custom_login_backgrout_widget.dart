import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/constants/app_images.dart';

class CustomLoginBackground extends StatelessWidget {
  final Widget? child; 

  const CustomLoginBackground({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          child: SvgPicture.asset(
            AppImages.bubble2Image,
            width: MediaQuery.of(context).size.width * 0.10,
            height: MediaQuery.of(context).size.height * 0.35,
            fit: BoxFit.cover,
          ),
        ),

        Positioned(
          top: -60,
          left: -60,
          child: SvgPicture.asset(
            AppImages.bubble1Image,
            width: MediaQuery.of(context).size.width * 0.7,
            height: MediaQuery.of(context).size.height * 0.44,
            fit: BoxFit.cover,
          ),
        ),

        Positioned(
          top: 120,
          right: 0,
          child: SvgPicture.asset(
            AppImages.bubble3Image,
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.height * 0.2,
            fit: BoxFit.cover,
          ),
        ),

        Positioned(
          bottom: -30,
          right: -5,
          child: SvgPicture.asset(
            AppImages.bubble4Image,
            width: MediaQuery.of(context).size.width * 0.3,
            height: MediaQuery.of(context).size.height * 0.25,
            fit: BoxFit.cover,
          ),
        ),

        if (child != null) child!,
      ],
    );
  }
}
