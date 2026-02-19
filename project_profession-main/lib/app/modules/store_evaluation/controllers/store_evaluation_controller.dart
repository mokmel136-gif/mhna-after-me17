import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../profile/controllers/profile_controller.dart' as import_profile;
import '../../vendor_dashboard/controllers/vendor_dashboard_controller.dart';

class StoreEvaluationController extends GetxController {
  // Evaluation fields
  final rating = 0.0.obs;
  final comment = ''.obs;
  final isLoading = false.obs;
  
  // Data from arguments
  late final Map<String, dynamic> storeData;

  @override
  void onInit() {
    super.onInit();
    storeData = Get.arguments ?? {'storeName': 'المتجر الرئيسي'};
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
    
    // Send to Vendor Dashboard for testing/simulation
    try {
      final vendorController = Get.find<VendorDashboardController>();
      
      // Get current user name from ProfileController
      String clientName = 'عميل';
      try {
        final profileController = Get.find<import_profile.ProfileController>();
        clientName = profileController.userName.value;
      } catch (e) {
        debugPrint('ProfileController not found: $e');
      }

      vendorController.addStoreReview(
        ratingValue: rating.value,
        commentText: comment.value,
        clientName: clientName,
      );
    } catch (e) {
      debugPrint('VendorDashboardController not found or error: $e');
    }

    isLoading.value = false;
    
    Get.snackbar(
      'نجاح',
      'تم إرسال تقييمك للمتجر بنجاح. شكراً لك!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.1),
      colorText: Colors.green,
    );
    
    Get.back();
  }
}
