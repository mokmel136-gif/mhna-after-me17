import 'package:get/get.dart';

import '../controllers/provider_data_controller.dart';

class ProviderDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProviderDataController>(
      () => ProviderDataController(),
    );
  }
}
