import 'package:get/get.dart';

import '../controllers/change_user_password_controller.dart';

class ChangeUserPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChangeUserPasswordController>(
      () => ChangeUserPasswordController(),
    );
  }
}
