import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project_profession/app/core/widgets/button_custom.dart';
import 'package:project_profession/app/modules/user_data/controllers/user_data_controller.dart';

import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/TextField.dart';

class UserDataView extends GetView<UserDataController> {
  const UserDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                        "سجل بياناتك",
                        style: FontManager.h1_40_500(
                          color: Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
                    ),
                    const SizedBox(height: 33),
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
                                return 'الرجاء إدخال الاسم';
                              }
                              return null;
                            },
                            TextController: controller.nameController,
                            textAlign: TextAlign.right,
                            ico: Icon(
                              Icons.person_outline,
                              size: 43,
                              color: ColorManager.primary,
                            ),
                            titl: "الاسم",
                            color: Theme.of(context).cardColor,
                          ),
                        )),
                    const SizedBox(height: 22),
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
                                return 'الرجاء إدخال رقم الجوال';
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
                            titl: "رقم الجوال",
                            color: Theme.of(context).cardColor,
                          ),
                        )),
                    const SizedBox(height: 22),
                    Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 33),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: ColorManager.primary,
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Obx(() => controller.isLoadingLocations.value
                              ? const Center(
                                  child: Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: CircularProgressIndicator(),
                                ))
                              : DropdownButtonFormField<int>(
                                  dropdownColor: Theme.of(context).cardColor,
                                  value: controller.selectedLocationId.value,
                                  isExpanded: true,
                                  decoration: InputDecoration(
                                    labelText: 'اختر المحافظة / المدينة',
                                    labelStyle:
                                        TextStyle(color: ColorManager.primary),
                                    prefixIcon: Icon(Icons.location_on,
                                        size: 30, color: ColorManager.primary),
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                  ),
                                  items: controller.locations.map((loc) {
                                    return DropdownMenuItem<int>(
                                      value: loc.id,
                                      child: Text(
                                        loc.displayName,
                                        style: FontManager.h2_16_400(
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyLarge!
                                              .color,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    controller.selectedLocationId.value = val;
                                  },
                                  validator: (value) => value == null
                                      ? 'الرجاء اختيار الموقع من القائمة'
                                      : null,
                                )),
                        )),
                    const SizedBox(height: 22),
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
                            TextController: controller.locationController,
                            textAlign: TextAlign.right,
                            ico: Icon(
                              Icons.map_outlined,
                              size: 37,
                              color: ColorManager.primary,
                            ),
                            titl: "العنوان بالتفصيل (اختياري)",
                            color: Theme.of(context).cardColor,
                          ),
                        )),
                    const SizedBox(height: 22),
                    const SizedBox(
                      height: 20,
                    ),
                    ButtonCustom(
                      text: 'حفظ',
                      textColor: Theme.of(context).textTheme.bodyLarge!.color,
                      onTap: () {
                        controller.saveUserData();
                      },
                      height: 60,
                      width: 300,
                      backgroundColor: ColorManager.splashGradientEnd,
                    ),
                    const SizedBox(
                      height: 40,
                    ),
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
            child: Obx(() => CircleAvatar(
                  radius: 60.r,
                  backgroundColor: Theme.of(context).cardColor,
                  backgroundImage: controller.userImage.value.isNotEmpty
                      ? FileImage(File(controller.userImage.value))
                          as ImageProvider
                      : null,
                  child: controller.userImage.value.isEmpty
                      ? Icon(Icons.person,
                          size: 60.r, color: ColorManager.primary)
                      : null,
                )),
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
