import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../controllers/settings_controller.dart';
import '../../../core/resources/color_manager.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        elevation: 0,
        title: Text(
          'الإعدادات',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyLarge!.color,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('تفضيلات التطبيق'),
              _buildSettingsCard([
                Obx(() => _buildSwitchTile(
                  title: 'الوضع المظلم',
                  subtitle: 'تفعيل الوضع الليلي لتجربة مريحة للعين',
                  icon: Icons.dark_mode_outlined,
                  value: controller.isDarkMode.value,
                  onChanged: controller.toggleTheme,
                )),
                Obx(() => _buildSwitchTile(
                  title: 'إشعارات التطبيق',
                  subtitle: 'تلقي تنبيهات بالطلبات والرسائل الجديدة',
                  icon: Icons.notifications_none_outlined,
                  value: controller.isNotificationsEnabled.value,
                  onChanged: controller.toggleNotifications,
                )),
              ]),
              
              SizedBox(height: 25.h),
              _buildSectionTitle('المتجر'),
              _buildSettingsCard([
                _buildActionTile(
                  title: 'تقييم المتجر',
                  subtitle: 'شاهد تقييمات العملاء لمتجرك',
                  icon: Icons.star_outline,
                  onTap: () => Get.toNamed(Routes.STORE_EVALUATION),
                ),
              ]),

              SizedBox(height: 25.h),
              _buildSectionTitle('حول التطبيق'),
              _buildSettingsCard([
                _buildActionTile(
                  title: 'حول التطبيق',
                  subtitle: 'تعرف أكثر على منصة مهنتي',
                  icon: Icons.info_outline,
                  onTap: controller.openAboutApp,
                ),
                _buildActionTile(
                  title: 'مركز الشكاوى',
                  subtitle: 'هل تواجه مشكلة؟ أرسل شكواك هنا',
                  icon: Icons.report_problem_outlined,
                  onTap: () => Get.toNamed(Routes.COMPLAINTS),
                ),
                _buildActionTile(
                  title: 'تواصل معنا',
                  subtitle: 'فريق الدعم الفني في خدمتكم',
                  icon: Icons.contact_support_outlined,
                  onTap: controller.openContactUs,
                ),
                _buildActionTile(
                  title: 'سياسة الخصوصية',
                  subtitle: 'كيف نحمي بياناتك وخصوصيتك',
                  icon: Icons.privacy_tip_outlined,
                  onTap: controller.openPrivacyPolicy,
                ),
              ]),

              Obx(() {
                if (!controller.isLoggedIn.value) return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 25.h),
                    _buildSectionTitle('منطقة الخطر'),
                    _buildSettingsCard([
                      ListTile(
                        onTap: controller.deleteAccount,
                        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                        leading: Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Icon(Icons.delete_forever_outlined, color: Colors.red, size: 24.sp),
                        ),
                        title: Text(
                          'حذف الحساب',
                          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                        subtitle: Text(
                          'حذف حسابك نهائياً من التطبيق',
                          style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                        ),
                        trailing: Icon(Icons.arrow_forward_ios, size: 14.sp, color: Colors.grey),
                      ),
                    ]),
                  ],
                );
              }),
              
              SizedBox(height: 30.h),
              Center(
                child: Text(
                  'إصدار النسخة 1.0.0',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h, right: 8.w),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: ColorManager.primary,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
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
        children: children.asMap().entries.map((entry) {
          int idx = entry.key;
          Widget child = entry.value;
          return Column(
            children: [
              child,
              if (idx != children.length - 1)
                Divider(height: 1, indent: 60.w, endIndent: 20.w, color: Colors.grey.withOpacity(0.1)),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      leading: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: ColorManager.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(icon, color: ColorManager.primary, size: 24.sp),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: ColorManager.primary,
      ),
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      leading: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: ColorManager.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(icon, color: ColorManager.primary, size: 24.sp),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 14.sp, color: Colors.grey),
    );
  }
}
