import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final box = GetStorage();
  final authService = AuthService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // التحقق مما إذا كان المستخدم مسجل الدخول مسبقاً
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkLoggedIn();
    });
  }

  void checkLoggedIn() {
    if (authService.isLoggedIn) {
      final userType = authService.userType;
      _navigateByUserType(userType);
    }
  }

  void _navigateByUserType(String userType) {
    switch (userType) {
      case 'vendor':
        Get.offAllNamed(Routes.VENDOR_DASHBOARD);
        break;
      case 'provider':
        Get.offAllNamed(Routes.PROVIDER_DASHBOARD);
        break;
      default:
        Get.offAllNamed(Routes.MAIN);
    }
  }

  /// تسجيل الدخول عبر API
  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    errorMessage.value = '';

    final result = await authService.login(
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    isLoading.value = false;

    if (result['success'] == true) {
      Get.snackbar(
        'نجاح',
        'تم تسجيل الدخول بنجاح',
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // التحقق مما إذا كان المستخدم قد أكمل بياناته
      if (authService.profileCompleted) {
        final userType = authService.userType;
        _navigateByUserType(userType);
      } else {
        // الذهاب لصفحة إكمال البيانات
        Get.toNamed(Routes.USER_DATA);
      }
    } else {
      errorMessage.value = result['message'] ?? 'فشل تسجيل الدخول';
      Get.snackbar(
        'خطأ',
        errorMessage.value,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void goToSignUp() {
    Get.toNamed(Routes.SIGN_UP);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
