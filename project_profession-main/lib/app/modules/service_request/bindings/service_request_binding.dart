import 'package:get/get.dart';

import '../controllers/service_request_controller.dart';

class ServiceRequestBinding extends Bindings {
  @override
  void dependencies() {
    final args = Get.arguments as Map<String, dynamic>;

    Get.lazyPut<ServiceRequestController>(
          () => ServiceRequestController(
        provider: args['provider'],
        serviceTitle: args['serviceTitle'],
        serviceIcon: args['serviceIcon'],
      ),
    );
  }
}

