import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../profile/controllers/profile_controller.dart';
import '../views/sub_views/vendor_store_data_view.dart';
import '../../../data/services/vendor_service.dart';
import '../../../routes/app_pages.dart';

class WorkingDay {
  final String dayName;
  bool isOpen;
  String openTime;
  String closeTime;

  WorkingDay({
    required this.dayName,
    this.isOpen = true,
    this.openTime = '09:00 ص',
    this.closeTime = '10:00 م',
  });
}

class VendorSettingsController extends GetxController {
  final VendorService _vendorService = Get.find<VendorService>();
  final workingDays = <WorkingDay>[].obs;

  // Store Data
  final storeNameController = TextEditingController();
  final storeDescController = TextEditingController();
  final storeLocationController =
      TextEditingController(); // Not used in API yet but kept locally

  RxString get storeLogo => _vendorService.storeLogo;
  RxString get storeBanner => _vendorService.storeBanner;

  final ImagePicker _picker = ImagePicker();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initWorkingDays();

    // Bind to VendorService values
    ever(_vendorService.storeName, (val) => storeNameController.text = val);
    ever(_vendorService.storeDescription,
        (val) => storeDescController.text = val);

    // Initial values
    storeNameController.text = _vendorService.storeName.value;
    storeDescController.text = _vendorService.storeDescription.value;

    final box = GetStorage();
    storeLocationController.text = box.read('storeLocation') ?? '';
  }

  Future<void> pickStoreImage(bool isLogo) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        if (isLogo) {
          // Update Logo via API
          isLoading.value = true;
          bool success = await _vendorService.updateStoreData(
            name: storeNameController.text,
            description: storeDescController.text,
            imagePath: image.path,
            email: _vendorService.storeEmail.value,
            phone: _vendorService.storePhone.value,
            location: _vendorService.storeLocation.value,
          );
          isLoading.value = false;

          if (success) {
            Get.snackbar('نجاح', 'تم تحديث شعار المتجر');
          }
        } else {
          // Update Banner (Local only for now as API doesn't support banner yet)
          _vendorService.storeBanner.value = image.path;
          final box = GetStorage();
          box.write('storeBanner', image.path);
        }
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل اختيار الصورة: $e');
    }
  }

  Future<void> saveStoreData() async {
    if (storeNameController.text.isEmpty) {
      Get.snackbar('تنبيه', 'يرجى إدخال اسم المتجر');
      return;
    }

    isLoading.value = true;

    // Saving Location locally (optional)
    final box = GetStorage();
    box.write('storeLocation', storeLocationController.text);

    bool success = await _vendorService.updateStoreData(
      name: storeNameController.text,
      description: storeDescController.text,
      email: _vendorService.storeEmail.value,
      phone: _vendorService.storePhone.value,
      location: _vendorService.storeLocation.value,
    );

    isLoading.value = false;

    if (success) {
      Get.snackbar(
        'تم الحفظ',
        'تم تحديث بيانات المتجر بنجاح',
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green,
      );
      // Give it a small delay to show the success message before going back
      Future.delayed(const Duration(seconds: 1), () => Get.back());
    }
  }

  // ... Working Days Logic (Keep as is, API doesn't support it yet) ...

  void _initWorkingDays() {
    final days = [
      'السبت',
      'الأحد',
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة'
    ];
    workingDays.assignAll(days.map((day) => WorkingDay(dayName: day)).toList());
  }

  void toggleDay(int index, bool val) {
    workingDays[index].isOpen = val;
    workingDays.refresh();
  }

  void updateTime(BuildContext context, int index, bool isOpenTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: 9, minute: 0),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );

    if (picked != null) {
      // Format time logic...
      // For simplicity just use picked.format(context)
      final timeStr = picked.format(context);
      if (isOpenTime) {
        workingDays[index].openTime = timeStr;
      } else {
        workingDays[index].closeTime = timeStr;
      }
      workingDays.refresh();
    }
  }

  void saveWorkingHours() {
    // API logic for working hours not implemented yet
    Get.snackbar(
      'تم الحفظ',
      'تم تحديث ساعات العمل بنجاح (محاكاة)',
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green,
    );
    Get.off(() => const VendorStoreDataView());
  }

  void onLogout() {
    if (Get.isRegistered<ProfileController>()) {
      Get.find<ProfileController>().logout();
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
