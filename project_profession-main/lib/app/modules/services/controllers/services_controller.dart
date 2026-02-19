import 'dart:developer';

import 'package:get/get.dart';
import 'package:project_profession/app/config/api_services.dart';
import 'package:project_profession/app/modules/services/models/service.dart';

import '../models/ServiceCategory.dart';
import '../models/serviceprovider.dart';

class ServicesController extends GetxController {
  RxList<ServiceCategory> servicecategoryL = <ServiceCategory>[].obs;
  RxList<ServiceProvider> serviceproviderL = <ServiceProvider>[].obs;


  final serviceTitle = 'أقسام الخدمات'.obs;
  final serviceIcon = ''.obs;

  late int categoryId;

  ApiServices apiser = ApiServices();

  @override
  void onInit() {
    super.onInit();

    /// استقبال البيانات من الصفحة السابقة
    if (Get.arguments != null && Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;

      categoryId = args['categoryId'];
      serviceTitle.value = args['title'] ?? serviceTitle.value;
      serviceIcon.value = args['icon'] ?? '';
    }

    loadData();
  }

  void loadData() async {
    await apiser.getApiServices(
      seccec: (seca, sepr) {
        servicecategoryL.assignAll(seca);
        serviceproviderL.assignAll(sepr);

        /// تصفية الخدمات حسب الفئة
      },
    );
  }

}

