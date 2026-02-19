import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project_profession/app/core/widgets/button_custom.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/core/widgets/TextField.dart';
import 'package:get/get.dart';

import '../../../data/services/vendor_service.dart';
import '../../../routes/app_pages.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../vendor_dashboard/controllers/vendor_dashboard_controller.dart';
import '../../vendor_dashboard/views/vendor_dashboard_view.dart';
import '../controllers/store_data_controller.dart';

class StoreDataView extends GetView<StoreDataController> {
  StoreDataView({super.key});

  // Move category and isEnabled logic to the controller if needed

  @override
  Widget build(BuildContext context) {
    Get.put(VendorService());
    Get.put(VendorDashboardController());
    Get.put(ProfileController());
    return Scaffold(
      // backgroundColor: ColorManager.primary[50]!,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Form(
        key: controller.formKey,
        child: Stack(
          children: [
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: ColorManager.primary,
                  ),
                  shape: BoxShape.circle,
                  color: Theme.of(context).cardColor,
                ),
              ),
            ),
            Positioned.fill(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    _buildProfileImagePicker(context),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        "سجل بيانات متجرك",
                        style: FontManager.h1_40_500(
                          color: Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
                    ),
                    const SizedBox(height: 33),

                    // اسم المتجر
                    // ... (existing field code for name, email, phone, description)
                    // (I will replace the whole column content to be safe and clean)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 33),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: ColorManager.primary,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Textfield(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال اسم المتجر';
                            }
                            return null;
                          },
                          TextController: controller.nameController,
                          textAlign: TextAlign.right,
                          ico: Icon(
                            Icons.store,
                            size: 43,
                            color: ColorManager.primary,
                          ),
                          titl: "اسم المتجر",
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // البريد الإلكتروني
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 33),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: ColorManager.primary,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Textfield(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال البريد الإلكتروني';
                            }
                            final rgEx =
                                RegExp(r'^[\w\.]+@([\w-]+\.)+[\w-]{2,3}$');
                            if (!rgEx.hasMatch(value)) {
                              return 'الرجاء إدخال بريد إلكتروني صحيح';
                            }
                            return null;
                          },
                          TextController: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          textAlign: TextAlign.right,
                          ico: Icon(
                            Icons.email_outlined,
                            size: 37,
                            color: ColorManager.primary,
                          ),
                          titl: "البريد الإلكتروني",
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // رقم الهاتف
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 33),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: ColorManager.primary,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Textfield(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال رقم الهاتف';
                            }
                            return null;
                          },
                          TextController: controller.phoneController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.right,
                          ico: Icon(
                            Icons.phone,
                            size: 37,
                            color: ColorManager.primary,
                          ),
                          titl: "رقم الهاتف",
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // الموقع
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 33),
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: ColorManager.primary,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Textfield(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال الموقع';
                            }
                            return null;
                          },
                          TextController: controller.locationController,
                          textAlign: TextAlign.right,
                          ico: Icon(
                            Icons.location_on_outlined,
                            size: 37,
                            color: ColorManager.primary,
                          ),
                          titl: "الموقع",
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // وصف المتجر
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 33),
                      child: Container(
                        width: double.infinity,
                        height: 120,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: ColorManager.primary,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Textfield(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال وصف المتجر';
                            }
                            return null;
                          },
                          TextController: controller.descriptionController,
                          maxLines: 3,
                          textAlign: TextAlign.right,
                          ico: Icon(
                            Icons.description_outlined,
                            size: 37,
                            color: ColorManager.primary,
                          ),
                          titl: "وصف المتجر",
                          color: Theme.of(context).cardColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    // زر حفظ البيانات
                    ButtonCustom(
                      text: 'حفظ',
                      textColor: Theme.of(context).textTheme.bodyLarge!.color,
                      onTap: () {
                        controller.saveData();
                      },
                      height: 60,
                      width: 300,
                      backgroundColor: ColorManager.splashGradientEnd,
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImagePicker(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            padding: EdgeInsets.all(4.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.primary, width: 2),
            ),
            child: Obx(() {
              final imagePath = controller.storeImage.value;
              ImageProvider? imageProvider;

              if (imagePath.isNotEmpty) {
                if (imagePath.startsWith('http')) {
                  imageProvider = NetworkImage(imagePath);
                } else {
                  imageProvider = FileImage(File(imagePath));
                }
              }

              return CircleAvatar(
                radius: 60.r,
                backgroundColor: Theme.of(context).cardColor,
                backgroundImage: imageProvider,
                child: imagePath.isEmpty
                    ? Icon(Icons.store, size: 60.r, color: ColorManager.primary)
                    : null,
              );
            }),
          ),
          GestureDetector(
            onTap: controller.pickImage,
            child: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                shape: BoxShape.circle,
                border: Border.all(color: ColorManager.primary, width: 2),
              ),
              child: Icon(Icons.edit, color: ColorManager.primary, size: 18.sp),
            ),
          ),
        ],
      ),
    );
  }
}
