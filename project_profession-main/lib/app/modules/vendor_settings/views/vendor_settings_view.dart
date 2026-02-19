import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';
import '../../../routes/app_pages.dart';
import '../controllers/vendor_settings_controller.dart';

class VendorSettingsView extends GetView<VendorSettingsController> {
  const VendorSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          // backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false, // Removed back button
          title: Text(
            'إعدادات التاجر',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.bodyLarge!.color,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: ColorManager.primary,
                      ),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5))
                      ]),
                  child: Column(
                    children: [
                      _buildSettingItem(
                        context,
                        icon: Icons.storefront,
                        title: 'بيانات المتجر',
                        subtitle: 'تعديل اسم المتجر، الشعار، والوصف',
                        iconColor: Colors.blue.shade100,
                        iconColorSymbol: Colors.blue,
                        onTap: () => Get.toNamed(Routes.VENDOR_STORE_DATA),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30.h),
                SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: controller.onLogout,
                    style: TextButton.styleFrom(
                      side: BorderSide(color: ColorManager.primary),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r)),
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      backgroundColor: Theme.of(context).cardColor,
                    ),
                    icon: Icon(Icons.logout, color: Colors.red),
                    label: Text(
                      'تسجيل الخروج',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(BuildContext context,
      {required IconData icon,
      required String title,
      String? subtitle,
      required Color iconColor,
      required Color iconColorSymbol,
      required VoidCallback onTap}) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      leading: Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle),
        child: Icon(icon, color: iconColorSymbol),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).textTheme.bodyLarge!.color,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(
                fontSize: 12.sp,
                color: Colors.grey,
              ),
            )
          : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
      onTap: onTap,
    );
  }
}
