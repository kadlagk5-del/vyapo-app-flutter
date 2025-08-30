import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/features/retail/controller/slider_controller.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/constants/app_strings/app_strings.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import 'package:vyapo_app/utils/widgets/buttons/primary_elevated_button.dart';
import 'package:vyapo_app/utils/widgets/text_form_fields/title_text_form_field.dart';

class OwnerDetailsScreen extends StatelessWidget {
  const OwnerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SliderController controller = Get.find();

    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final emailController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              Text(
                AppStrings.businessDetailsText,
                style: AppTextStyle.mediumNormalText.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackTextColor,
                ),
              ),
              25.height,
              _buildDetailsCard(
                firstNameController,
                lastNameController,
                emailController,
                controller,
              ),
              20.height,
              _buildSliderIndicator(controller),
              20.height,
              _buildButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: SvgPicture.asset(
            AppImages.backArrowIcon,
            height: 17,
            width: 17,
            color: AppColors.darkOrange,
          ),
        ),
        10.width,
        PrimaryElevatedButton(
          height: 27,
          // width: 50,
          fontSize: 14,
          onPressed: () {},
          buttonColor: AppColors.darkOrange,
          label: AppStrings.skipText,
        )
      ],
    );
  }

  Widget _buildDetailsCard(
    TextEditingController firstNameController,
    TextEditingController lastNameController,
    TextEditingController emailController,
    SliderController controller,
  ) {
    return Container(
      height: 585,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.softWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: AppColors.greyColor,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          15.height,
          Text(
            AppStrings.ownerDetailsText,
            style: AppTextStyle.mediumNormalText.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.blackTextColor,
            ),
          ),
          TitleTextFormField(
            controller: firstNameController,
            hintText: AppStrings.firstNameHint,
            // fillColor: AppColors.textFormFieldColor,
          ),
          // 5.height,
          TitleTextFormField(
            controller: lastNameController,
            hintText: AppStrings.lastNameHint,
            // fillColor: AppColors.textFormFieldColor,
          ),
          // 25.height,
          TitleTextFormField(
            controller: lastNameController,
            hintText: AppStrings.lastNameHint,
            // fillColor: AppColors.textFormFieldColor,
          ),
          // 25.height,
          TitleTextFormField(
            controller: emailController,
            hintText: AppStrings.enterYourEmail,
            keyboardType: TextInputType.emailAddress,
            // fillColor: AppColors.textFormFieldColor,
          ),
          40.height,
          Text(
            AppStrings.genderText,
            style: AppTextStyle.mediumNormalText.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.blackTextColor,
            ),
            
          ),
          30.height,
          _buildGenderButtons(controller),
        ],
      ),
    );
  }

  Widget _buildGenderButtons(SliderController controller) {
    return Row(
      children: [
        Expanded(
          child: PrimaryElevatedButton(
            label: AppStrings.maleText,
            height: 50,
            width: double.infinity,
            borderRadius: 10,
           buttonColor: AppColors.darkOrange,
            textColor: AppColors.blackColor,
            onPressed: () => controller.changeIndex(1),
          ),
        ),
        10.width,
        Expanded(
          child: PrimaryElevatedButton(
            label: AppStrings.femaleText,
            height: 50,
            width: double.infinity,
            borderRadius: 10,
            buttonColor: AppColors.darkOrange,
            textColor: AppColors.blackColor,
            onPressed: () => controller.changeIndex(1),
          ),
        ),
      ],
    );
  }

  Widget _buildSliderIndicator(SliderController controller) {
    return GetBuilder<SliderController>(
      id: SliderController.indicatorKey,
      builder: (_) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: controller.selectedIndex == index
                    ? AppColors.darkOrangeColor
                    : Colors.grey.shade400,
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: PrimaryElevatedButton(
          buttonColor: AppColors.buttonColor,
          textColor: AppColors.whiteColor,
          label: AppStrings.nextText,
          onPressed: () {},
          borderRadius: 12,
          padding: const EdgeInsets.symmetric(vertical: 16),
          fontSize: 18,
        ),
      ),
    );
  }
}
