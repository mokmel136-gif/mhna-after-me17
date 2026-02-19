import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../../routes/app_pages.dart';
import '../../profile/controllers/profile_controller.dart';

class AccountInformationController extends GetxController {
  final box = GetStorage();
  
  final userName = ''.obs;
  final userEmail = ''.obs;
  final userPhone = ''.obs;
  final userImage = ''.obs;
  final userType = ''.obs;
  final status = 'نشط'.obs;
  final joinDate = '2023-10-15'.obs;

  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    userName.value = box.read('userName') ?? 'زائر';
    userEmail.value = box.read('userEmail') ?? 'guest@example.com';
    userPhone.value = box.read('userPhone') ?? 'غير متوفر';
    userImage.value = box.read('userImage') ?? '';
    userType.value = _getUserTypeLabel(box.read('userType') ?? 'customer');
  }

  String _getUserTypeLabel(String type) {
    switch (type) {
      case 'vendor':
        return 'تاجر';
      case 'provider':
        return 'مقدم خدمة';
      default:
        return 'عميل عادي';
    }
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        userImage.value = image.path;
        box.write('userImage', image.path);
        // Also update ProfileController if needed
        try {
          final profileController = Get.find<ProfileController>();
          profileController.refreshUserData();
        } catch (e) {
          debugPrint('ProfileController not found: $e');
        }
        Get.snackbar('نجاح', 'تم تحديث الصورة الشخصية بنجاح');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل اختيار الصورة: $e');
    }
  }

  void updateUserInfo() {
    Get.toNamed(Routes.DATA_USER_MODIFICATION)?.then((Value) => _loadUserData());
  }

  void changePassword() {
    Get.toNamed(Routes.CHANGE_USER_PASSWORD);
  }
}
