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
  ProfileController controller = Get.put(ProfileController());
  @override
  Widget build(BuildContext context) {
    final ProfileController c = controller;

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
            child: GetBuilder<ProfileController>(
              builder: (state) => Column(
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
                  (state.profile?.firstName ?? '').isNotEmpty
                      ? '${state.profile?.firstName ?? ''} ${state.profile?.lastName ?? ''}'.trim()
                      : '—',
                  style: AppTextStyle.smallHeader.copyWith(
                      color: AppColors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                4.height,
                Text(
                  state.profile?.designation ?? '—',
                  style: AppTextStyle.smallHeader
                      .copyWith(color: AppColors.black, fontSize: 14),
                ),
                2.height,
                Text(
                  state.profile?.role ?? '—',
                  style: AppTextStyle.smallHeader
                      .copyWith(color: AppColors.black, fontSize: 14),
                ),
                6.height,
                Text(
                  state.profile?.phone ?? '—',
                  style: AppTextStyle.smallHeader
                      .copyWith(color: Colors.black, fontSize: 14),
                ),
              ],
            ),
            ),
          ),
          20.height,

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //  Personal Info
                  GetBuilder<ProfileController>(
                    id: c.personalId,
                    builder: (state) => DetailsCard(
                      title: "Personal Information",
                      isOpen: state.personalOpen,
                      onTap: state.togglePersonal,
                      content: Column(
                        children: [
                          InfoRow("Email :", state.profile?.email ?? '—'),
                          InfoRow("Phone :", state.profile?.phone ?? '—'),
                          InfoRow("Status :", state.profile?.status ?? '—'),
                          const InfoRow("Blood Group :", "-"),
                        ],
                      ),
                    ),
                  ),
                  // Organization
                  GetBuilder<ProfileController>(
                    id: c.organizationid,
                    builder: (state) => DetailsCard(
                      title: "Organization",
                      isOpen: state.organizationOpen,
                      onTap: state.toggleOrganization,
                      content: Column(
                        children: [
                          const InfoRow("Company :", "-"),
                          const InfoRow("Department :", "-"),
                          InfoRow("Role :", state.profile?.role ?? '—'),
                          InfoRow("Position :", state.profile?.designation ?? '—'),
                          InfoRow("Employee ID :", state.profile?.employeeId ?? '—'),
                        ],
                      ),
                    ),
                  ),
                  //  Family Info
                  GetBuilder<ProfileController>(
                    id: c.familyId,
                    builder: (state) => DetailsCard(
                      title: "Family Information",
                      isOpen: state.familyOpen,
                      onTap: state.toggleFamily,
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
                    id: c.addressId,
                    builder: (state) => DetailsCard(
                      title: "Addresses",
                      isOpen: state.addressOpen,
                      onTap: state.toggleAddress,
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
