import 'package:get/get.dart';

import '../controllers/pieces_controller.dart';

class PiecesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PiecesController>(
      () => PiecesController(),
    );
  }
}
