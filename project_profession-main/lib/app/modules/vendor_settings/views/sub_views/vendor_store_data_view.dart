import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/resources/color_manager.dart';
import '../../controllers/vendor_settings_controller.dart';

class VendorStoreDataView extends GetView<VendorSettingsController> {
  const VendorStoreDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'بيانات المتجر',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildImagesSection(context),
            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                children: [
                  _buildTextField(context,
                      label: 'اسم المتجر',
                      hint: 'أدخل اسم المتجر',
                      controller: controller.storeNameController),
                  SizedBox(height: 20.h),
                  _buildTextField(context,
                      label: 'وصف المتجر',
                      hint: 'أدخل وصف مختصر للمتجر',
                      maxLines: 3,
                      controller: controller.storeDescController),
                  SizedBox(height: 20.h),
                  _buildTextField(context,
                      label: 'الموقع',
                      hint: 'أدخل موقع المتجر',
                      controller: controller.storeLocationController),
                  SizedBox(height: 20.h),
                  SizedBox(height: 40.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.saveStoreData,
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: ColorManager.primary),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r)),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        backgroundColor: Theme.of(context).cardColor,
                      ),
                      // style: ElevatedButton.styleFrom(
                      //   backgroundColor: ColorManager.primary,
                      //   padding: EdgeInsets.symmetric(vertical: 15.h),
                      //   shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(10.r)),
                      // ),
                      child: Text('حفظ التغييرات',
                          style: TextStyle(
                              fontSize: 16.sp,
                              color:
                                  Theme.of(context).textTheme.bodyLarge!.color,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagesSection(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: Stack(
        children: [
          // Profile Image (Logo)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Stack(
                children: [
                  Obx(() {
                    final logoPath = controller.storeLogo.value;
                    return CircleAvatar(
                      radius: 50.r,
                      backgroundColor: ColorManager.primary,
                      child: CircleAvatar(
                        radius: 47.r,
                        backgroundColor: Theme.of(context).cardColor,
                        backgroundImage: logoPath.isNotEmpty
                            ? (logoPath.startsWith('http')
                                ? NetworkImage(logoPath)
                                : FileImage(File(logoPath))) as ImageProvider
                            : const AssetImage('assets/images/product1.png'),
                      ),
                    );
                  }),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => controller.pickStoreImage(true),
                      child: CircleAvatar(
                        radius: 16.r,
                        backgroundColor: Theme.of(context).cardColor,
                        child: Icon(Icons.camera_alt,
                            color: ColorManager.primary, size: 16.sp),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(BuildContext context,
      {required String label,
      required String hint,
      int maxLines = 1,
      required TextEditingController controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.bodyLarge!.color)),
        SizedBox(height: 10.h),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey),
            filled: true,
            // fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide(
                color: ColorManager.primary,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide(
                color: ColorManager.primary,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15.r),
              borderSide: BorderSide(color: ColorManager.primary),
            ),
            // border: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(10.r),
            //   borderSide: BorderSide(color: ColorManager.primary,),
            // ),
          ),
        ),
      ],
    );
  }
}
