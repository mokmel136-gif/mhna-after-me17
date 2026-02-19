import 'package:get/get.dart';

import '../controllers/sear_ch_controller.dart';

class SearChBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearChController>(
      () => SearChController(),
    );
  }
}
