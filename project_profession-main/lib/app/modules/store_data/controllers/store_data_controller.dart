import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../../data/services/vendor_service.dart';
import '../../../routes/app_pages.dart';

class StoreDataController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();

  final storeImage = ''.obs;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        storeImage.value = image.path;
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل اختيار الصورة: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    final box = GetStorage();
    nameController.text = box.read('storeName') ?? '';
    emailController.text = box.read('storeEmail') ?? '';
    phoneController.text = box.read('storePhone') ?? '';
    descriptionController.text = box.read('storeDescription') ?? '';
    locationController.text = box.read('storeLocation') ?? '';
    storeImage.value = box.read('storeImage') ?? '';
  }

  Future<void> saveData() async {
    if (!formKey.currentState!.validate()) return;

    if (storeImage.value.isEmpty) {
      Get.snackbar(
        'تنبيه',
        'الرجاء اختيار صورة للمتجر',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final vendorService = Get.find<VendorService>();

      Get.dialog(const Center(child: CircularProgressIndicator()),
          barrierDismissible: false);

      final success = await vendorService.updateStoreData(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        location: locationController.text.trim(),
        description: descriptionController.text.trim(),
        imagePath: storeImage.value,
      );

      Get.back(); // Close loading dialog

      if (success) {
        // Register as store in ProfileController
        final profileController = Get.find<ProfileController>();
        profileController.createStore();

        Get.snackbar(
          'نجاح',
          'تم حفظ بيانات المتجر بنجاح',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Navigate directly to Vendor Dashboard
        Get.offAllNamed(Routes.VENDOR_DASHBOARD);
      }
    } catch (e) {
      if (Get.isDialogOpen == true) Get.back();
      Get.snackbar('خطأ', 'حدث خطأ أثناء حفظ البيانات: $e');
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    super.onClose();
  }
}
