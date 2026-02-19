import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  final box = GetStorage();
  final authService = AuthService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  /// تسجيل حساب جديد عبر API
  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    errorMessage.value = '';

    print('📤 Registering new user: ${emailController.text.trim()}');

    final result = await authService.register(
      fullName: '', // سيتم إكماله في صفحة UserData
      email: emailController.text.trim(),
      password: passwordController.text,
      passwordConfirmation: confirmPasswordController.text,
      userType: 0, // عميل افتراضياً
    );

    isLoading.value = false;

    print('📥 Registration result: ${result['success']}');

    if (result['success'] == true) {
      Get.snackbar(
        'نجاح',
        'تم إنشاء الحساب بنجاح',
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // دائماً ننتقل لصفحة إكمال البيانات بعد التسجيل الجديد
      print('🔀 Navigating to UserData page');
      Get.offAllNamed(Routes.USER_DATA);
    } else {
      errorMessage.value = result['message'] ?? 'فشل في إنشاء الحساب';

      // عرض أخطاء التحقق التفصيلية
      if (result['errors'] != null) {
        final errors = result['errors'] as Map<String, dynamic>;
        final errorList = <String>[];
        errors.forEach((key, value) {
          if (value is List) {
            errorList.addAll(value.cast<String>());
          }
        });
        if (errorList.isNotEmpty) {
          errorMessage.value = errorList.join('\n');
        }
      }

      print('❌ Registration failed: ${errorMessage.value}');

      Get.snackbar(
        'خطأ',
        errorMessage.value,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );
    }
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء إدخال البريد الإلكتروني';
    }
    final rgEx = RegExp(r'^[\w\.]+@([\w-]+\.)+[\w-]{2,3}$');
    if (!rgEx.hasMatch(value)) {
      return 'الرجاء إدخال بريد إلكتروني بشكل صحيح';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء إدخال كلمة المرور';
    }
    if (value.length < 8) {
      return 'يجب أن تكون كلمة المرور اكثر من 8';
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء تأكيد كلمة المرور';
    }
    if (value != passwordController.text) {
      return 'كلمة المرور غير متطابقة';
    }
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
