import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/routes/app_pages.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  ProfileController get controller {
    try {
      return Get.find<ProfileController>();
    } catch (e) {
      return Get.put(ProfileController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildHeader(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                children: [
                  _buildProfileMenuItem(
                    context: context,
                    icon: Icons.person_outline_rounded,
                    title: 'معلومات الحساب',
                    onTap: () {
                      if (controller.isLoggedIn.value) {
                        if (controller.isAccount.value) {
                          Get.toNamed(Routes.ACCOUNT_INFORMATION);
                        } else {
                          Get.toNamed(Routes.USER_DATA);
                        }
                      } else {
                        Get.toNamed(Routes.LOGIN);
                      }
                    },
                  ),
                  _buildProfileMenuItem(
                    context: context,
                    icon: Icons.location_on_outlined,
                    title: 'عناوين التوصيل',
                    onTap: () => Get.toNamed(Routes.ADDRESS),
                  ),
                  _buildProfileMenuItem(
                    context: context,
                    icon: Icons.assignment_outlined,
                    title: 'طلباتي',
                    onTap: () => Get.toNamed(Routes.ORDERS),
                  ),
                  _buildProfileMenuItem(
                    context: context,
                    icon: Icons.notifications_none_rounded,
                    title: 'التنبيهات',
                    onTap: () => Get.toNamed(Routes.NOTIFICATIONS),
                  ),
                  _buildProfileMenuItem(
                    context: context,
                    icon: Icons.favorite_border_rounded,
                    title: 'المفضلة',
                    onTap: () => Get.toNamed(Routes.FAVORITES),
                  ),
                  _buildProfileMenuItem(
                    context: context,
                    icon: Icons.settings_outlined,
                    title: 'الإعدادات',
                    onTap: () => Get.toNamed(Routes.SETTINGS),
                  ),
                  // مقدم خدمة
                  Obx(() {
                    if (controller.hasStore.value) return const SizedBox.shrink();
                    return _buildProfileMenuItem(
                      context: context,
                      icon: Icons.construction,
                      title: 'مقدم الخدمة',
                      onTap: () {
                        if (controller.isLoggedIn.value) {
                          if (controller.isProvider.value) {
                            Get.toNamed(Routes.PROVIDER_DASHBOARD);
                          } else {
                            Get.toNamed(Routes.PROVIDER_DATA);
                          }
                        } else {
                          Get.toNamed(Routes.LOGIN);
                        }
                      },
                    );
                  }),

                  // متجر
                  Obx(() {
                    if (controller.isProvider.value) return const SizedBox.shrink();
                    return _buildProfileMenuItem(
                      context: context,
                      icon: Icons.add_business,
                      title: 'متجر',
                      onTap: () {
                        if (controller.isLoggedIn.value) {
                          if (controller.hasStore.value) {
                            Get.toNamed(Routes.VENDOR_DASHBOARD);
                          } else {
                            Get.toNamed(Routes.STORE_DATA);
                          }
                        } else {
                          Get.toNamed(Routes.LOGIN);
                        }
                      },
                    );
                  }),

                  SizedBox(height: 20.h),
                  Obx(() => controller.isLoggedIn.value
                      ? _buildLogoutButton(context)
                      : const SizedBox.shrink()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 220.h,
      backgroundColor: Theme.of(context).cardColor,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            // gradient: LinearGradient(
            //   begin: Alignment.topCenter,
            //   end: Alignment.bottomCenter,
            //   colors: [
            //     ColorManager.primary,
            //     ColorManager.primary[700]!,
            //   ],
            // ),
          ),
          // The SingleChildScrollView is already present, which should handle overflow
          // within the FlexibleSpaceBar's background.
          // The overflow might be due to the Column's content exceeding the
          // expandedHeight without proper constraints or if the SingleChildScrollView
          // isn't effectively constraining its child.
          // Adding a SizedBox with a fixed height to the Column might help,
          // or ensuring the content fits within the expandedHeight.
          // For now, we'll assume the SingleChildScrollView is the intended fix.
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              SizedBox(height: 65.h),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
              Obx(() => CircleAvatar(
                radius: 50.r,
                backgroundColor: ColorManager.primary,
                child: CircleAvatar(
                  radius: 46.r,
                  backgroundImage: controller.userImage.value.isNotEmpty
                      ? FileImage(File(controller.userImage.value)) as ImageProvider
                      : null,
                  backgroundColor: Theme.of(context).cardColor,
                  child: controller.userImage.value.isEmpty
                      ? Icon(Icons.person, size: 46.r, color: ColorManager.primary)
                      : null,
                ),
              )),
                  // Container(
                  //   padding: EdgeInsets.all(4.w),
                  //   decoration: BoxDecoration(
                  //     color: Theme.of(context).cardColor,
                  //     shape: BoxShape.circle,
                  //     border: Border.all(color: ColorManager.primary, width: 2),
                  //   ),
                  //   child: Icon(Icons.edit, color: ColorManager.primary, size: 20.w),
                  // ),
                ],
              ),
              SizedBox(height: 16.h),
              Obx(() => Text(
                controller.userName.value,
                style: FontManager.h1_24_700(color: Theme.of(context).textTheme.bodyLarge!.color),
              )),
              Obx(() => Text(
                controller.userEmail.value,
                style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color),
              )),
            ],
          ),
        ),
      ),
    )
    );
  }

  Widget _buildProfileMenuItem({
    required IconData icon,
    required String title,
    final RxBool? value,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            // color: ColorManager.grayShades[50],
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, color: ColorManager.primary, size: 24.w),
        ),
        title: Text(
          title,
          style: FontManager.h2_16_400(
            color: Theme.of(context).textTheme.bodyLarge!.color,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios, // Using back icon for RTL arrow
          size: 16.w,
          color: ColorManager.grayShades[300],
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),

      ),
    );
  }




  Widget _buildLogoutButton(BuildContext context) {
    return InkWell(
      onTap: () {
        // Clear user type and login state from storage via controller
        controller.clearUserType();
        // Handle logout
        Get.offAllNamed(Routes.MAIN);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
          border: Border.all(color: ColorManager.primary),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout_rounded, color: ColorManager.error, size: 24.w),
            SizedBox(width: 12.w),
            Text(
              'تسجيل الخروج',
              style: FontManager.h2_16_400(
                color: ColorManager.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
