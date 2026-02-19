import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/resources/color_manager.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../../routes/app_pages.dart';

class ProviderDataController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();
  final serviceType = ''.obs;

  final providerImage = ''.obs;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        providerImage.value = image.path;
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل اختيار الصورة: $e');
    }
  }

  @override
  void onInit() {
    super.onInit();
    final box = GetStorage();
    nameController.text = box.read('providerName') ?? '';
    emailController.text = box.read('providerEmail') ?? '';
    phoneController.text = box.read('providerPhone') ?? '';
    descriptionController.text = box.read('providerDescription') ?? '';
    locationController.text = box.read('providerLocation') ?? '';
    providerImage.value = box.read('providerImage') ?? '';
    serviceType.value = box.read('providerServiceType') ?? '';
  }

  void saveData() {
    if (formKey.currentState!.validate()) {
      if (serviceType.value.isEmpty) {
        Get.snackbar('خطأ', 'الرجاء اختيار نوع الخدمة',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: ColorManager.primary.withOpacity(0.1),
            colorText: ColorManager.primary);
        return;
      }

      final box = GetStorage();
      box.write('providerName', nameController.text);
      box.write('providerEmail', emailController.text);
      box.write('providerPhone', phoneController.text);
      box.write('providerDescription', descriptionController.text);
      box.write('providerLocation', locationController.text);
      box.write('providerImage', providerImage.value);
      box.write('providerServiceType', serviceType.value);
      
      // Register as provider in ProfileController
      final profileController = Get.find<ProfileController>();
      profileController.registerProvider();
  
      // Navigate directly to Provider Dashboard
      Get.offNamed(Routes.PROVIDER_DASHBOARD);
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
