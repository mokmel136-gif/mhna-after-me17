import 'package:get/get.dart';

import '../controllers/vendor_reviews_controller.dart';

class VendorReviewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VendorReviewsController>(
      () => VendorReviewsController(),
    );
  }
}
