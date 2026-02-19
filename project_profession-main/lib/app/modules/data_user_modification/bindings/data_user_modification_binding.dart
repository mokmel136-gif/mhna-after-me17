import 'package:get/get.dart';

import '../controllers/data_user_modification_controller.dart';

class DataUserModificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DataUserModificationController>(
      () => DataUserModificationController(),
    );
  }
}
