import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../../../core/widgets/button_custom.dart';
import '../../../core/widgets/TextField.dart';
import '../controllers/data_user_modification_controller.dart';

class DataUserModificationView extends GetView<DataUserModificationController> {
  const DataUserModificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'تعديل البيانات',
          style: FontManager.h1_24_700(color: Theme.of(context).textTheme.bodyLarge!.color),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildProfileImagePicker(context),
                const SizedBox(height: 32),
                
                _buildFieldContainer(
                  context,
                  Textfield(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال الاسم';
                      }
                      return null;
                    },
                    TextController: controller.nameController,
                    textAlign: TextAlign.right,
                    ico: Icon(Icons.person_outline, size: 24.sp, color: ColorManager.primary),
                    titl: "الاسم",
                    color: Theme.of(context).cardColor,
                  ),
                ),
                
                const SizedBox(height: 16),
                
                _buildFieldContainer(
                  context,
                  Textfield(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال رقم الجوال';
                      }
                      return null;
                    },
                    TextController: controller.phoneController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.right,
                    ico: Icon(Icons.phone_outlined, size: 24.sp, color: ColorManager.primary),
                    titl: "رقم الجوال",
                    color: Theme.of(context).cardColor,
                  ),
                ),
                
                const SizedBox(height: 16),
  
                _buildFieldContainer(
                  context,
                  Textfield(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال البريد الإلكتروني';
                      }
                      if (!GetUtils.isEmail(value)) {
                        return 'بريد إلكتروني غير صالح';
                      }
                      return null;
                    },
                    TextController: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    textAlign: TextAlign.right,
                    ico: Icon(Icons.email_outlined, size: 24.sp, color: ColorManager.primary),
                    titl: "البريد الإلكتروني",
                    color: Theme.of(context).cardColor,
                  ),
                ),
                
                const SizedBox(height: 16),
  
                _buildFieldContainer(
                  context,
                  Textfield(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال الموقع';
                      }
                      return null;
                    },
                    TextController: controller.locationController,
                    textAlign: TextAlign.right,
                    ico: Icon(Icons.location_on_outlined, size: 24.sp, color: ColorManager.primary),
                    titl: "الموقع",
                    color: Theme.of(context).cardColor,
                  ),
                ),
  
                const SizedBox(height: 40),
                
                ButtonCustom(
                  text: 'حفظ التعديلات',
                  textColor: Theme.of(context).textTheme.bodyLarge!.color,
                  onTap: controller.saveUserData,
                  height: 55.h,
                  width: double.infinity,
                  backgroundColor: ColorManager.primary,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFieldContainer(BuildContext context, Widget child) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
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
                  ? FileImage(File(controller.userImage.value)) as ImageProvider
                  : null,
              child: controller.userImage.value.isEmpty
                  ? Icon(Icons.person, size: 60.r, color: ColorManager.primary)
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
