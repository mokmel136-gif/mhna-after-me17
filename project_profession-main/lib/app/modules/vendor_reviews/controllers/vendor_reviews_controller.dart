import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../vendor_dashboard/controllers/vendor_dashboard_controller.dart' as import_dashboard;

class VendorReviewsController extends GetxController {
  //TODO: Implement VendorReviewsController

  // Stats
  final averageRating = 4.5.obs;
  final completedOrders = 124.obs;
  final totalReviews = 85.obs;

  // My Reviews List
  final myReviews = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyData();
  }

  void _loadDummyData() {
    myReviews.value = [
      {
        'id': '1',
        'jobTitle': 'طقم كراسي سفرة مودرن',
        'clientName': 'خالد السعيد',
        'location': 'صنعاء، حي حدة',
        'completedDate': '12 أكتوبر 2023',
        'rating': 5,
        'comment': 'جودة المنتج ممتازة جداً وتعاملي مع التجار كان سلس للغاية. شكراً!',
        'price': 1200,
        'icon': Icons.devices_other,
        'iconColor': const Color(0xFF8D6E63),
      },
      {
        'id': '2',
        'jobTitle': 'طاولة قهوة خشبية',
        'clientName': 'سارة الحسن',
        'location': 'عدن، القلوعة',
        'completedDate': '10 أكتوبر 2023',
        'rating': 4,
        'comment': 'المنتج جميل وتغليف ممتاز، فقط تأخر الشحن قليلاً.',
        'price': 450,
        'icon': Icons.electrical_services_outlined,
        'iconColor': const Color(0xFF6D4C41),
      },
      {
        'id': '3',
        'jobTitle': 'أباجورة مكتب ذكية',
        'clientName': 'محمد العريقي',
        'location': 'تعز، الحوبان',
        'completedDate': '05 أكتوبر 2023',
        'rating': 5,
        'comment': 'إضاءة رائعة وتصميم عصري، المتجر رائع جداً.',
        'price': 150,
        'icon': Icons.light,
        'iconColor': const Color(0xFFFFC107),
      },
      {
        'id': '4',
        'jobTitle': 'رفوف جدارية ديكور',
        'clientName': 'أمل القحطاني',
        'location': 'صنعاء، شارع الستين',
        'completedDate': '01 أكتوبر 2023',
        'rating': 5,
        'comment': 'منتج مطابق للوصف وسرعة في التوصيل. أنصح بالتعامل معه.',
        'price': 300,
        'icon': Icons.construction,
        'iconColor': const Color(0xFF4CAF50),
      },
    ];
  }

  void changeTab(int index) {
    try {
      final dashboardController = Get.find<import_dashboard.VendorDashboardController>();
      dashboardController.changeTab(index);
    } catch (e) {
      Get.back();
    }
  }
}
