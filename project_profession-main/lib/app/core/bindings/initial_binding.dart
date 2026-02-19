import 'package:get/get.dart';

import '../../modules/cart/controllers/cart_controller.dart';
import '../../modules/favorites/controllers/favorites_service.dart';
import '../../modules/profile/controllers/profile_controller.dart';
import '../../modules/main/controllers/main_controller.dart';
import '../../modules/home/controllers/home_controller.dart';
import '../../modules/orders/controllers/orders_controller.dart';
import '../../modules/pieces/controllers/pieces_controller.dart';
import '../../modules/services/controllers/services_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(FavoritesService(), permanent: true);
    Get.put(CartController(), permanent: true);
    Get.put(ProfileController(), permanent: true);
    Get.put(MainController(), permanent: true);
    Get.put(HomeController(), permanent: true);
    Get.put(OrdersController(), permanent: true);
    Get.put(PiecesController(), permanent: true);
    Get.put(ServicesController(), permanent: true);
  }
}
