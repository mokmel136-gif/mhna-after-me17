import 'package:get/get.dart';

import '../controllers/store_data_controller.dart';

class StoreDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreDataController>(
      () => StoreDataController(),
    );
  }
}
