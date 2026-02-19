import 'package:get/get.dart';
import '../controllers/favorites_service.dart';
import '../controllers/favorites_controller.dart';

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoritesController>(
      () => FavoritesController(),
    );
     Get.lazyPut<FavoritesService>(
      () => FavoritesService(),
       fenix: true,
    );
  }
}
