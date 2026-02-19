import 'package:get/get.dart';

import '../controllers/main_controller.dart';
import '../../chat_ai/controllers/chat_ai_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(
      () => MainController(),
    );
    Get.lazyPut<ChatAiController>(
      () => ChatAiController(),
    );
  }
}
