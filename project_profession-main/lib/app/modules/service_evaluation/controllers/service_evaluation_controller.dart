import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../provider_dashboard/controllers/provider_dashboard_controller.dart';

class ServiceEvaluationController extends GetxController {
  // Evaluation fields
  final rating = 0.0.obs;
  final comment = ''.obs;
  final isLoading = false.obs;
  
  // Data from arguments
  late final Map<String, dynamic> orderData;

  @override
  void onInit() {
    super.onInit();
    orderData = Get.arguments ?? {};
  }

  void updateRating(double value) {
    rating.value = value;
  }

  void updateComment(String value) {
    comment.value = value;
  }

  Future<void> submitEvaluation() async {
    if (rating.value == 0) {
      Get.snackbar(
        'تنبيه',
        'يرجى اختيار تقييم قبل الإرسال',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.withOpacity(0.1),
        colorText: Colors.orange,
      );
      return;
    }

    isLoading.value = true;
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    isLoading.value = false;
    
    Get.snackbar(
      'نجاح',
      'تم إرسال تقييمك بنجاح. شكراً لك!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.1),
      colorText: Colors.green,
    );
    
    Get.back();
  }
}
