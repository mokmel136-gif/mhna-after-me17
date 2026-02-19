import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:project_profession/app/core/resources/color_manager.dart';
import 'package:project_profession/app/core/resources/font_manager.dart';
import 'package:project_profession/app/routes/app_pages.dart';
import '../../../core/services/theme_service.dart';

class SettingsController extends GetxController {
  final ThemeService _themeService = ThemeService();
  final _box = GetStorage();
  
  final isDarkMode = false.obs;
  final isNotificationsEnabled = true.obs;
  final isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _themeService.isDarkMode;
    isNotificationsEnabled.value = _box.read('notifications_enabled') ?? true;
    isLoggedIn.value = _box.read('isLoggedIn') ?? false;
  }

  void toggleTheme(bool value) {
    _themeService.switchTheme();
    isDarkMode.value = _themeService.isDarkMode;
  }

  void toggleNotifications(bool value) {
    isNotificationsEnabled.value = value;
    _box.write('notifications_enabled', value);
    Get.snackbar(
      'تنبيه',
      value ? 'تم تفعيل التنبيهات' : 'تم إيقاف التنبيهات',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: value ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
    );
  }

  void openAboutApp() {
    _showInformationDialog(
      title: 'حول التطبيق',
      content: 'تطبيق "مهنتي" هو منصتك الشاملة لخدمات الصيانة وقطع الغيار. نهدف لربط العملاء بأفضل الفنيين والمتاجر بكل سهولة وأمان.',
    );
  }

  void openContactUs() {
    _showInformationDialog(
      title: 'تواصل معنا',
      content: 'يمكنكم التواصل معنا عبر البريد الإلكتروني: support@mehnati.com\nأو عبر الواتساب: +966 500 000 000',
    );
  }

  void openPrivacyPolicy() {
    _showInformationDialog(
      title: 'سياسة الخصوصية',
      content: 'نحن نلتزم بحماية بياناتك الشخصية. يتم استخدام بياناتك فقط لتحسين تجربتك في التطبيق وتسهيل التواصل مع مقدمي الخدمة.',
    );
  }

  void deleteAccount() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        title: const Text(
          'حذف الحساب',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          textAlign: TextAlign.center,
        ),
        content: const Text(
          'هل أنت متأكد من رغبتك في حذف الحساب نهائياً؟ هذا الإجراء لا يمكن التراجع عنه وسيتم مسح كافة بياناتك.',
          textAlign: TextAlign.center,
        ),
        actions: [
          Row(
            children: [
              Expanded(
                 child: TextButton(
                   onPressed: () => Get.back(),
                   style: TextButton.styleFrom(
                     side: BorderSide(color: ColorManager.primary),
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                     padding: EdgeInsets.symmetric(vertical: 16.h,),
                   ),
                   child: Text(
                     'إلغاء',
                     style: FontManager.h2_14_400(color: ColorManager.primary, fontWeight: FontWeight.bold),
                   ),
                 ),
                // TextButton(
                //   onPressed: () => Get.back(),
                //   child: const Text('إلغاء'),
                // ),
              ),
              SizedBox(width: 20,),
              Expanded(
                child: TextButton(
                  onPressed: () {
                    // Clear all local data
                    _box.erase();
                    // Navigate to initial route (Login)
                    Get.offAllNamed(Routes.LOGIN);
                    Get.snackbar(
                      'تم الحذف',
                      'تم حذف الحساب بنجاح',
                      backgroundColor: Colors.red.withOpacity(0.1),
                      colorText: Colors.red,
                    );
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: ColorManager.error.withOpacity(0.1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                  ),
                  child: Text(
                    'حذف الحساب',
                    style: FontManager.h2_14_400(color: ColorManager.error, fontWeight: FontWeight.bold),
                  ),
                )
                // ElevatedButton(
                //   onPressed: () {
                //     // Clear all local data
                //     _box.erase();
                //     // Navigate to initial route (Login)
                //     Get.offAllNamed(Routes.LOGIN);
                //     Get.snackbar(
                //       'تم الحذف',
                //       'تم حذف الحساب بنجاح',
                //       backgroundColor: Colors.red.withOpacity(0.1),
                //       colorText: Colors.red,
                //     );
                //   },
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: Colors.red,
                //     foregroundColor: Colors.white,
                //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                //   ),
                //   child: const Text('حذف الحساب'),
                // ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showInformationDialog({required String title, required String content}) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        content: Text(content, textAlign: TextAlign.center),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }
}
