import 'package:get/get.dart';

import '../controllers/all_seller_controller.dart';

class AllSellerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllSellerController>(
      () => AllSellerController(),
    );
  }
}
