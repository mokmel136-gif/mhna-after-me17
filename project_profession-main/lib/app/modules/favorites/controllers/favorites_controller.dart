import 'package:get/get.dart';
import 'favorites_service.dart';

class FavoritesController extends GetxController {
  final _favoritesService = Get.find<FavoritesService>();

  // Expose the global favorites list
  List<FavoriteItem> get favoritesItems => _favoritesService.favoriteItems;
  
  void removeFromFavorites(String id) {
    _favoritesService.removeFavorite(id);
    Get.snackbar(
      'تم الحذف', 
      'تم حذف المنتج من المفضلة',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.primaryColor.withOpacity(0.1),
    );
  }
}
