import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../core/resources/font_manager.dart';
import '../controllers/account_information_controller.dart';

class AccountInformationView extends GetView<AccountInformationController> {
  const AccountInformationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            'معلومات الحساب',
            style: FontManager.h2_18_700(color: Theme.of(context).textTheme.bodyLarge!.color),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).textTheme.bodyLarge!.color),
            onPressed: () => Get.back(),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              _buildProfileImage(context),
              SizedBox(height: 32.h),
              _buildInfoSection(context),
              SizedBox(height: 24.h),
              _buildAdditionalInfoSection(context),
              SizedBox(height: 32.h),
              _buildActionButtons(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImage(BuildContext context) {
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
                  ? Icon(Icons.person, size: 60.r, color: ColorManager.primary,)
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

  Widget _buildInfoSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildInfoRow(Icons.person_outline, 'الاسم الكامل', controller.userName),
          const Divider(height: 32),
          _buildInfoRow(Icons.email_outlined, 'البريد الإلكتروني', controller.userEmail),
          const Divider(height: 32),
          _buildInfoRow(Icons.phone_outlined, 'رقم الهاتف', controller.userPhone),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, RxString value) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: ColorManager.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, color: ColorManager.primary, size: 20.sp),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: ColorManager.grayShades[400],
                ),
              ),
              Obx(() => Text(
                value.value,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Get.context!.textTheme.bodyLarge!.color,
                ),
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAdditionalInfoSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ColorManager.primary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات إضافية',
            style: FontManager.h2_14_400(color: Theme.of(context).textTheme.bodyLarge!.color),
          ),
          SizedBox(height: 16.h),
          _buildDetailRow('نوع المستخدم', controller.userType.value),
          SizedBox(height: 12.h),
          _buildDetailRow('الحالة', controller.status.value, isStatus: true),
          SizedBox(height: 12.h),
          _buildDetailRow('تاريخ التسجيل', controller.joinDate.value),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isStatus = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: ColorManager.grayShades[400]),
        ),
        if (isStatus)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20.r),
              // border: Border.all(color: ColorManager.primary)
            ),
            child: Text(
              value,
              style: TextStyle(fontSize: 12.sp, color: Colors.green, fontWeight: FontWeight.bold),
            ),
          )
        else
          Text(
            value,
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500, color: Get.context!.textTheme.bodyLarge!.color),
          ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: controller.updateUserInfo,
          style: ElevatedButton.styleFrom(
            side: BorderSide(color: ColorManager.primary),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
            padding: EdgeInsets.symmetric(vertical: 16.h),
            backgroundColor: Theme.of(context).cardColor,
          ),
          // style: ElevatedButton.styleFrom(
          //   backgroundColor: ColorManager.primary,
          //   minimumSize: Size(double.infinity, 50.h),
          //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          // ),
          child: Text('تعديل البيانات', style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold)),
        ),
        SizedBox(height: 16.h),
        OutlinedButton(
          onPressed: controller.changePassword,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(double.infinity, 50.h),
            side: BorderSide(color: ColorManager.primary),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.r)),
            padding: EdgeInsets.symmetric(vertical: 16.h),
            backgroundColor: Theme.of(context).cardColor,
          ),
          // style: OutlinedButton.styleFrom(
          //   minimumSize: Size(double.infinity, 50.h),
          //   side: BorderSide(color: ColorManager.primary),
          //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          // ),
          child: Text('تغيير كلمة المرور', style: FontManager.h2_16_400(color: Theme.of(context).textTheme.bodyLarge!.color, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
