import 'package:get/get.dart';

import '../controllers/store_evaluation_controller.dart';

class StoreEvaluationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StoreEvaluationController>(
      () => StoreEvaluationController(),
    );
  }
}
