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

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final ProfileController c = controller;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: GetBuilder<ProfileController>(
        builder: (state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Failed to load profile',
                      style:
                          AppTextStyle.smallHeader.copyWith(color: Colors.red),
                    ),
                    8.height,
                    Text(
                      state.errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                    12.height,
                    ElevatedButton(
                      onPressed: state.loadProfile,
                      child: const Text('Retry'),
                    )
                  ],
                ),
              ),
            );
          }

          final client = state.profile?.clients?.isNotEmpty == true
              ? state.profile!.clients!.first
              : null;
          final user = state.profile?.user;

          return Column(
            children: [
              // Header Section
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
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
                        Text(
                          "Profile",
                          style: AppTextStyle.largeNormalText.copyWith(
                            color: AppColors.black,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                    16.height,
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: (user?.profileImage != null &&
                                  (user!.profileImage!).isNotEmpty)
                              ? NetworkImage(user.profileImage!)
                              : (client?.orgnDetails?.isNotEmpty == true &&
                                      (client!.orgnDetails!.first.logo ?? '')
                                          .isNotEmpty)
                                  ? NetworkImage(
                                      client.orgnDetails!.first.logo!)
                                  : const AssetImage(AppImages.kidsImage)
                                      as ImageProvider,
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
                      user?.fullName.isNotEmpty == true
                          ? user!.fullName
                          : (client?.primaryContact?.isNotEmpty == true
                              ? client!.primaryContact!.first.name ?? "—"
                              : "—"),
                      style: AppTextStyle.smallHeader.copyWith(
                        color: AppColors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    4.height,
                    Text(
                      client?.orgnDetails?.isNotEmpty == true
                          ? client!.orgnDetails!.first.orgnName ?? "—"
                          : "—",
                      style: AppTextStyle.smallHeader.copyWith(
                        color: AppColors.black,
                        fontSize: 14,
                      ),
                    ),
                    2.height,
                    Text(
                      (user?.email?.isNotEmpty == true
                              ? user!.email
                              : (client?.primaryContact?.isNotEmpty == true
                                  ? client!.primaryContact!.first.email
                                  : null)) ??
                          "—",
                      style: AppTextStyle.smallHeader.copyWith(
                        color: AppColors.black,
                        fontSize: 14,
                      ),
                    ),
                    6.height,
                    Text(
                      (user?.phone?.isNotEmpty == true
                              ? user!.phone
                              : (client?.primaryContact?.isNotEmpty == true
                                  ? client!.primaryContact!.first.phoneNumber
                                  : null)) ??
                          "—",
                      style: AppTextStyle.smallHeader.copyWith(
                        color: Colors.black,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              20.height,

              // Body
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Personal Info
                      GetBuilder<ProfileController>(
                        id: c.personalId,
                        builder: (state) {
                          final client =
                              state.profile?.clients?.isNotEmpty == true
                                  ? state.profile!.clients!.first
                                  : null;
                          final user = state.profile?.user;

                          final email = (user?.email?.isNotEmpty == true)
                              ? user!.email!
                              : (client?.primaryContact?.isNotEmpty == true
                                  ? client!.primaryContact!.first.email ?? "—"
                                  : "—");
                          final phone = (user?.phone?.isNotEmpty == true)
                              ? user!.phone!
                              : (client?.primaryContact?.isNotEmpty == true
                                  ? client!.primaryContact!.first.phoneNumber ??
                                      "—"
                                  : "—");
                          final status = user?.status?.isNotEmpty == true
                              ? user!.status!
                              : client?.status ?? "—";
                          final shortName =
                              client?.primaryInfo?.isNotEmpty == true
                                  ? client!.primaryInfo!.first.shortName ?? "—"
                                  : "—";

                          return DetailsCard(
                            title: "Personal Information",
                            isOpen: state.personalOpen,
                            onTap: state.togglePersonal,
                            content: Column(
                              children: [
                                InfoRow("Email :", email),
                                InfoRow("Phone :", phone),
                                InfoRow("Short Name :", shortName),
                                InfoRow("Status :", status),
                              ],
                            ),
                          );
                        },
                      ),

                      // Organization
                      GetBuilder<ProfileController>(
                        id: c.organizationid,
                        builder: (state) {
                          final client =
                              state.profile?.clients?.isNotEmpty == true
                                  ? state.profile!.clients!.first
                                  : null;

                          final company =
                              client?.orgnDetails?.isNotEmpty == true
                                  ? client!.orgnDetails!.first.orgnName ?? "—"
                                  : "—";
                          final role = client?.orgnDetails?.isNotEmpty == true
                              ? client!.orgnDetails!.first.orgnType ?? "—"
                              : "—";
                          final address =
                              client?.orgnDetails?.isNotEmpty == true
                                  ? client!.orgnDetails!.first.address ?? "—"
                                  : "—";
                          final orgEmail =
                              client?.primaryInfo?.isNotEmpty == true
                                  ? client!.primaryInfo!.first.orgnEmail ?? "—"
                                  : "—";
                          final orgPhone =
                              client?.primaryInfo?.isNotEmpty == true
                                  ? client!.primaryInfo!.first.orgnPhone ?? "—"
                                  : "—";
                          final parent = client?.primaryInfo?.isNotEmpty == true
                              ? client!.primaryInfo!.first.parentOrgn ?? "—"
                              : "—";
                          final empId = client?.id ?? "—";

                          return DetailsCard(
                            title: "Organization",
                            isOpen: state.organizationOpen,
                            onTap: state.toggleOrganization,
                            content: Column(
                              children: [
                                InfoRow("Company :", company),
                                InfoRow("Role :", role),
                                InfoRow("Address :", address),
                                InfoRow("Org Email :", orgEmail),
                                InfoRow("Org Phone :", orgPhone),
                                InfoRow("Parent Orgn :", parent),
                                InfoRow("Employee ID :", empId),
                              ],
                            ),
                          );
                        },
                      ),

                      // Family Info (left static)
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

                      // Addresses (from orgn address shown above; keep section for layout)
                      GetBuilder<ProfileController>(
                        id: c.addressId,
                        builder: (state) {
                          final client =
                              state.profile?.clients?.isNotEmpty == true
                                  ? state.profile!.clients!.first
                                  : null;
                          final address =
                              client?.orgnDetails?.isNotEmpty == true
                                  ? client!.orgnDetails!.first.address ?? "—"
                                  : "—";
                          return DetailsCard(
                            title: "Addresses",
                            isOpen: state.addressOpen,
                            onTap: state.toggleAddress,
                            content: Column(
                              children: [
                                InfoRow("Registered Address :", address),
                              ],
                            ),
                          );
                        },
                      ),
                      20.height,
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
