import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:project_profession/app/modules/orders/controllers/orders_controller.dart';

import '../../services/models/serviceprovider.dart';

class ServiceRequestController extends GetxController {

  final ServiceProvider provider;
  final String serviceTitle;
  final String serviceIcon;

  ServiceRequestController({
    required this.provider,
    required this.serviceTitle,
    required this.serviceIcon,
  }) {
    selectedServiceType.value = serviceTitle;
  }

  final currentStep = 3.obs;
  final selectedServiceType = ''.obs;
  final photos = <String>[].obs;
  final selectedLocation = 'الموقع غير محدد'.obs;
  final latitude = 21.5433.obs; // Default to Jeddah for now
  final longitude = 39.1925.obs;
  final isLocationLoading = false.obs;
  
  // Detailed address components for manual editing
  final street = ''.obs;
  final district = ''.obs;
  final city = ''.obs;
  final region = ''.obs;
  
  final streetController = TextEditingController();
  final districtController = TextEditingController();
  final cityController = TextEditingController();
  final regionController = TextEditingController();
  
  final selectedDate = Rxn<DateTime>();
  final selectedTime = Rxn<TimeOfDay>();
  final descriptionController = TextEditingController();

  final _picker = ImagePicker();

  // Completion Getters
  bool get isStep1Completed => true;
  bool get isStep2Completed => true;
  bool get isStep3Completed => photos.isNotEmpty;
  bool get isStep4Completed => selectedLocation.value.isNotEmpty && selectedLocation.value != 'الموقع غير محدد' && !isLocationLoading.value;
  bool get isStep5Completed => selectedDate.value != null && selectedTime.value != null;
  bool get isStep6Completed => descriptionController.text.trim().isNotEmpty;

  Future<void> pickPhoto(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('المعرض'),
              onTap: () {
                addPhoto('gallery');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('الكاميرا'),
              onTap: () {
                addPhoto('camera');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> addPhoto(String source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source == 'camera' ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 70,
      );

      if (image != null) {
        photos.add(image.path);
        update();
      }
    } catch (e) {
      Get.snackbar('خطأ', 'تعذر اختيار الصورة: $e', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void removePhoto(int index) {
    if (index >= 0 && index < photos.length) {
      photos.removeAt(index);
      update();
    }
  }

  Future<void> fetchCurrentLocation() async {
    try {
      isLocationLoading.value = true;
      update();

      // Explicitly request permission using permission_handler for better reliability
      ph.PermissionStatus status = await ph.Permission.locationWhenInUse.request();
      
      if (status.isPermanentlyDenied) {
        isLocationLoading.value = false;
        update();
        Get.snackbar('تنبيه', 'إذن الموقع مرفوض بشكل دائم. يرجى تفعيله من إعدادات الهاتف.', backgroundColor: Colors.orange, colorText: Colors.white);
        ph.openAppSettings();
        return;
      }

      if (!status.isGranted) {
        isLocationLoading.value = false;
        update();
        Get.snackbar('تنبيه', 'يجب الموافقة على إذن الموقع لتحديد موقع الخدمة.', backgroundColor: Colors.orange, colorText: Colors.white);
        return;
      }

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        isLocationLoading.value = false;
        update();
        Get.snackbar('تنبيه', 'خدمات الموقع (GPS) غير مفعلة.', backgroundColor: Colors.orange, colorText: Colors.white);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.best);
      latitude.value = position.latitude;
      longitude.value = position.longitude;

      await _getAddressFromCoords(position.latitude, position.longitude);

    } catch (e) {
      print('Location error: $e');
      if (e.toString().contains('permission')) {
        selectedLocation.value = 'خطأ في الأذونات: تأكد من إضافة الأذونات في Manifest وإعادة تشغيل التطبيق';
      } else {
        selectedLocation.value = 'تعذر الحصول على الموقع، يرجى المحاولة يدوياً';
      }
    } finally {
      isLocationLoading.value = false;
      update();
    }
  }

  Future<void> _getAddressFromCoords(double lat, double lng) async {
    try {
      isLocationLoading.value = true;
      update();

      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        
        street.value = place.thoroughfare ?? place.name ?? '';
        district.value = place.subLocality ?? place.subAdministrativeArea ?? '';
        city.value = place.locality ?? '';
        region.value = place.administrativeArea ?? '';
        
        streetController.text = street.value;
        districtController.text = district.value;
        cityController.text = city.value;
        regionController.text = region.value;
        
        updateAddressFromFields();
      } else {
        selectedLocation.value = 'تم تحديد الموقع (${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)})';
      }
    } catch (e) {
      print('Geocoding error: $e');
      selectedLocation.value = 'تم تحديد الموقع (${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)})';
    } finally {
      isLocationLoading.value = false;
      update();
    }
  }

  void updateAddressFromFields() {
    street.value = streetController.text;
    district.value = districtController.text;
    city.value = cityController.text;
    region.value = regionController.text;

    List<String> parts = [];
    if (street.value.isNotEmpty) parts.add('شارع ${street.value}');
    if (district.value.isNotEmpty) parts.add('حي ${district.value}');
    if (city.value.isNotEmpty) parts.add('مدينة ${city.value}');
    if (region.value.isNotEmpty) parts.add('منطقة ${region.value}');
    
    if (parts.isNotEmpty) {
      selectedLocation.value = parts.join(' - ');
    } else {
      selectedLocation.value = 'الموقع غير محدد';
    }
    update();
  }

  void setDate(DateTime date) {
    selectedDate.value = date;
    update();
  }

  void setTime(TimeOfDay time) {
    selectedTime.value = time;
    update();
  }

  void submitRequest() {
    if (!isStep5Completed || !isStep6Completed) {
      Get.snackbar(
        'تنبيه',
        'يرجى إكمال جميع الخطوات أولاً',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final ordersController = Get.find<OrdersController>();
      
      final newOrder = OrderItem(
        id: (DateTime.now().millisecondsSinceEpoch % 100000).toString(),
        date: DateFormat('d MMMM yyyy', 'ar').format(DateTime.now()),
        status: 'جديد',
        total: 0.0, // Fixed or to be determined by the provider
        subtotal: 0.0,
        deliveryFee: 0.0,
        itemCount: 1,
        deliveryAddress: selectedLocation.value,
        products: [
          {
            'title': 'خدمة $serviceTitle',
            'price': 0.0,
            'quantity': 1,
            'provider': provider.name,
            'description': descriptionController.text.trim(),
            'date': selectedDate.value != null ? DateFormat('yyyy-MM-dd').format(selectedDate.value!) : '',
            'time': selectedTime.value?.format(Get.context!) ?? '',
            'photos': List<String>.from(photos),
          }
        ],
      );

      ordersController.addOrder(newOrder);

      Get.back();
      Get.snackbar(
        'ناجح',
        'تم إرسال طلبك لمزود الخدمة بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print('Error submitting request: $e');
      Get.snackbar('خطأ', 'تعذر إرسال الطلب، يرجى المحاولة لاحقاً', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  void onInit() {
    super.onInit();
    descriptionController.addListener(() {
      update();
    });
  }

  @override
  void onClose() {
    descriptionController.dispose();
    super.onClose();
  }


}
