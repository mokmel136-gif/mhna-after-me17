import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/app_pages.dart';

class LocationModel {
  final int id;
  final String governorate;
  final String district;

  LocationModel({
    required this.id,
    required this.governorate,
    required this.district,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'],
      governorate: json['governorate'],
      district: json['district'],
    );
  }

  String get displayName => "$governorate - $district";
}

class UserDataController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController =
      TextEditingController(); // This will be for the detailed address
  final box = GetStorage();
  final authService = AuthService();

  final userImage = ''.obs;
  final isLoading = false.obs;
  final isLoadingLocations = false.obs;
  final locations = <LocationModel>[].obs;
  final selectedLocationId = RxnInt();
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    fetchLocations();
  }

  Future<void> fetchLocations() async {
    isLoadingLocations.value = true;
    try {
      final result = await authService.getLocations();
      isLoadingLocations.value = false;

      if (result['success'] == true) {
        final List data = result['data'];
        locations
            .assignAll(data.map((e) => LocationModel.fromJson(e)).toList());
        print('✅ Loaded ${locations.length} locations from database');
      } else {
        print('❌ Failed to load locations: ${result['message']}');
      }
    } catch (e) {
      isLoadingLocations.value = false;
      print('❌ Error fetching locations: $e');
    }
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        userImage.value = image.path;
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل اختيار الصورة: $e');
    }
  }

  /// حفظ بيانات المستخدم عبر API
  Future<void> saveUserData() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedLocationId.value == null) {
      Get.snackbar('تنبيه', 'الرجاء اختيار المحافظة والمديرية');
      return;
    }

    isLoading.value = true;

    print(
        '📤 Saving user data: name="${nameController.text.trim()}", phone="${phoneController.text.trim()}", location_id=${selectedLocationId.value}');

    final result = await authService.updateProfile(
      fullName: nameController.text.trim(),
      phone: phoneController.text.trim().isNotEmpty
          ? phoneController.text.trim()
          : null,
      locationId: selectedLocationId.value,
      addressDescription: locationController.text.trim().isNotEmpty
          ? locationController.text.trim()
          : null,
    );

    isLoading.value = false;

    print('📥 Update profile result: $result');

    if (result['success'] == true) {
      // حفظ البيانات محلياً أيضاً
      box.write('userName', nameController.text.trim());
      box.write('userPhone', phoneController.text.trim());
      box.write('userLocationId', selectedLocationId.value);
      box.write(
          'userLocationName',
          locations
              .firstWhere((l) => l.id == selectedLocationId.value)
              .displayName);
      box.write('userImage', userImage.value);

      // تحديد أن المستخدم أكمل بياناته
      await authService.setProfileCompleted();

      print('✅ User data saved successfully');

      Get.snackbar(
        'نجاح',
        'تم حفظ البيانات بنجاح',
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // الانتقال إلى الصفحة الرئيسية حسب نوع المستخدم
      await Future.delayed(const Duration(milliseconds: 500));
      final userType = authService.userType;
      print('🔀 Navigating based on userType: $userType');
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
    } else {
      print('❌ Failed to save user data: ${result['message']}');
      Get.snackbar(
        'خطأ',
        result['message'] ?? 'فشل في حفظ البيانات',
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    locationController.dispose();
    super.onClose();
  }
}
