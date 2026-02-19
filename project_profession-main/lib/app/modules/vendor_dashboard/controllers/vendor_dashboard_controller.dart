import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/services/vendor_service.dart';
import '../../../routes/app_pages.dart';

class VendorDashboardController extends GetxController {
  final VendorService _vendorService = Get.find<VendorService>();

  RxString get storeLogo => _vendorService.storeLogo;
  RxString get storeName => _vendorService.storeName;
  RxString get storeDescription => _vendorService.storeDescription;

  // Stats - Mapped from VendorService
  RxInt get productCount => RxInt(
      int.tryParse(_vendorService.stats['product_count']?.toString() ?? '0') ??
          0);
  RxInt get newOrders => RxInt(
      int.tryParse(_vendorService.stats['new_orders']?.toString() ?? '0') ?? 0);
  RxInt get completedOrders => RxInt(int.tryParse(
          _vendorService.stats['completed_orders']?.toString() ?? '0') ??
      0);
  RxInt get totalSales => RxInt(
      int.tryParse(_vendorService.stats['total_sales']?.toString() ?? '0') ??
          0);

  // Rating Stats (Dummy for now until implemented in backend)
  final averageRating = 4.5.obs;
  final totalReviews = 48.obs;
  final storeReviews = <Map<String, dynamic>>[].obs;

  final tabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _vendorService.fetchStats();
  }

  void changeTab(int index) {
    tabIndex.value = index;
    if (index == 0) {
      _vendorService.fetchStats();
    } else if (index == 1) {
      _vendorService.fetchProducts();
    }
  }

  void onAddProduct() {
    Get.toNamed(Routes.ADD_PRODUCT);
  }

  void onMyProducts() {
    changeTab(1);
  }

  void addStoreReview({
    required double ratingValue,
    required String commentText,
    required String clientName,
  }) {
    final newReview = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'clientName': clientName.isNotEmpty ? clientName : 'عميل',
      'date': DateTime.now().toString().split(' ')[0],
      'rating': ratingValue.toInt(),
      'comment': commentText,
    };

    storeReviews.insert(0, newReview);

    // Update stats locally
    final oldTotal = totalReviews.value;
    final oldAverage = averageRating.value;

    totalReviews.value = oldTotal + 1;
    averageRating.value =
        ((oldAverage * oldTotal) + ratingValue) / (oldTotal + 1);

    storeReviews.refresh();
  }

  void showProfileDialog() {
    Get.dialog(
      Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'صورة الملف الشخصي',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.h),
              CircleAvatar(
                radius: 60.r,
                backgroundImage: AssetImage('assets/images/user_avatar.png'),
                backgroundColor: Colors.grey[200],
              ),
              SizedBox(height: 20.h),
              ElevatedButton.icon(
                onPressed: () {
                  _pickImage();
                },
                icon: Icon(Icons.camera_alt),
                label: Text('تغيير الصورة'),
                style: ElevatedButton.styleFrom(
                  padding:
                      EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              TextButton(
                onPressed: () => Get.back(),
                child: Text('إغلاق', style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    // Basic implementation for image picker
    Get.back();
    Get.snackbar(
      'تنبيه',
      'سيتم تنفيذ تغيير الصورة قريباً',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
