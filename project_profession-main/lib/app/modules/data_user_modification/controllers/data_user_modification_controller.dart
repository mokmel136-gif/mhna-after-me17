import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../profile/controllers/profile_controller.dart';

class DataUserModificationController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final locationController = TextEditingController();

  final box = GetStorage();
  final userImage = ''.obs;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  void _loadUserData() {
    nameController.text = box.read('userName') ?? '';
    phoneController.text = box.read('userPhone') ?? '';
    emailController.text = box.read('userEmail') ?? '';
    locationController.text = box.read('userLocation') ?? '';
    userImage.value = box.read('userImage') ?? '';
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

  void saveUserData() {
    if (formKey.currentState!.validate()) {
      box.write('userName', nameController.text);
      box.write('userPhone', phoneController.text);
      box.write('userEmail', emailController.text);
      box.write('userLocation', locationController.text);
      box.write('userImage', userImage.value);
// ... existing refresh logic

      // Update ProfileController if it's alive
      try {
        if (Get.isRegistered<ProfileController>()) {
          Get.find<ProfileController>().refreshUserData();
        }
      } catch (e) {
        debugPrint('ProfileController update error: $e');
      }

      Get.back();
      Get.snackbar('نجاح', 'تم تحديث البيانات بنجاح',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
    } else {
      Get.snackbar('خطأ', 'الرجاء ملء الحقول المطلوبة',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    locationController.dispose();
    super.onClose();
  }
}
