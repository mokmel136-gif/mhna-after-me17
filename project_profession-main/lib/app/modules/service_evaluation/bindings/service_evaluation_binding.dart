import 'package:get/get.dart';

import '../controllers/service_evaluation_controller.dart';

class ServiceEvaluationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceEvaluationController>(
      () => ServiceEvaluationController(),
    );
  }
}
