import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:vyapo_app/utils/constants/app_colors.dart';
import 'package:vyapo_app/utils/constants/app_images.dart';
import 'package:vyapo_app/utils/extension/sized_box_extension.dart';
import 'package:vyapo_app/utils/themes/app_text_style.dart';
import '../controller/profile_controller.dart';
import '../widget/profile_widget.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  ProfileController controller = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          //  Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: const BoxDecoration(
              color: AppColors.lightBrownColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        AppImages.circularBackArrowIcon,
                        height: 22,
                        width: 22,
                        fit: BoxFit.contain,
                      ),
                    ),
                    5.width,
                    Text("Profile",
                        style: AppTextStyle.largeNormalText
                            .copyWith(color: AppColors.black, fontSize: 20)),
                  ],
                ),
                16.height,
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(AppImages.kidsImage),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        height: 28,
                        width: 28,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          size: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ],
                ),
                12.height,
                Text(
                  "Rao Ghuge",
                  style: AppTextStyle.smallHeader.copyWith(
                      color: AppColors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                4.height,
                Text(
                  "The Baap Company",
                  style: AppTextStyle.smallHeader
                      .copyWith(color: AppColors.black, fontSize: 14),
                ),
                2.height,
                Text(
                  "Super Admin",
                  style: AppTextStyle.smallHeader
                      .copyWith(color: AppColors.black, fontSize: 14),
                ),
                6.height,
                Text(
                  "8689988686",
                  style: AppTextStyle.smallHeader
                      .copyWith(color: Colors.black, fontSize: 14),
                ),
              ],
            ),
          ),
          20.height,

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //  Personal Info
                  GetBuilder<ProfileController>(
                    id: controller.personalId,
                    builder: (c) => DetailsCard(
                      title: "Personal Information",
                      isOpen: c.personalOpen,
                      onTap: c.togglePersonal,
                      content: const Column(
                        children: [
                          InfoRow("Email :", "Vikasbhatkule@gmail.com"),
                          InfoRow("Phone :", "9890229131"),
                          InfoRow("Status :", "Active"),
                          InfoRow("Blood Group :", "O+ve"),
                        ],
                      ),
                    ),
                  ),
                  // Organization
                  GetBuilder<ProfileController>(
                    id: controller.organizationid,
                    builder: (c) => DetailsCard(
                      title: "Organization",
                      isOpen: c.organizationOpen,
                      onTap: c.toggleOrganization,
                      content: const Column(
                        children: [
                          InfoRow("Company :", "Vaypoo "),
                          InfoRow("Department :", "Administration"),
                          InfoRow("Role :", "Super Admin"),
                          InfoRow("Position :", "CEO"),
                          InfoRow("Employee ID :", "EMP001"),
                        ],
                      ),
                    ),
                  ),
                  //  Family Info
                  GetBuilder<ProfileController>(
                    id: controller.familyId,
                    builder: (c) => DetailsCard(
                      title: "Family Information",
                      isOpen: c.familyOpen,
                      onTap: c.toggleFamily,
                      content: const Column(
                        children: [
                          InfoRow("Father :", "Pandurang"),
                          InfoRow("Father Email :", "efef@gmail.com"),
                          InfoRow("Father Phone :", "9890229131"),
                        ],
                      ),
                    ),
                  ),
                  // Addresses
                  GetBuilder<ProfileController>(
                    id: controller.addressId,
                    builder: (c) => DetailsCard(
                      title: "Addresses",
                      isOpen: c.addressOpen,
                      onTap: c.toggleAddress,
                      content: const Column(
                        children: [
                          InfoRow(
                            "Shipping Address :",
                            "234, Kalas, Ahmednagar, ",
                          ),
                          InfoRow(
                            "Billing Address :",
                            "234, pune, Ahmednagar,",
                          ),
                        ],
                      ),
                    ),
                  ),
                  20.height,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
