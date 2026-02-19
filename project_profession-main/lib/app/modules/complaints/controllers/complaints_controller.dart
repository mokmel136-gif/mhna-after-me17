import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/resources/color_manager.dart';

class ComplaintsController extends GetxController {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final RxString selectedCategory = 'عام'.obs;
  final categories = ['عام', 'تقني', 'اقتراح', 'بلاغ عن محتوى'].obs;

  final RxBool isLoading = false.obs;

  void submitComplaint() async {
    if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
      Get.snackbar(
        'تبيبه',
        'يرجى ملء جميع الحقول المطلوبة',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    isLoading.value = false;
    
    Get.snackbar(
      'شكراً لك',
      'تم إرسال شكواك بنجاح. سنقوم بمراجعتها في أقرب وقت.',
      backgroundColor: ColorManager.primary,
      colorText: Colors.white,
    );

    // Clear form
    titleController.clear();
    descriptionController.clear();
    selectedCategory.value = 'عام';
    
    Get.back();
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
