import 'package:get/get.dart';

class AllSellerController extends GetxController {
  final RxList<Map<String, dynamic>> stores = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> filteredStores = <Map<String, dynamic>>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isRatingAscending = true.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is List) {
      final list = (Get.arguments as List).cast<Map<String, dynamic>>();
      stores.assignAll(list);
      filteredStores.assignAll(list);
    }
  }

  void searchStores(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredStores.assignAll(stores);
    } else {
      filteredStores.assignAll(
        stores.where((s) => s['name']!.toLowerCase().contains(query.toLowerCase())).toList(),
      );
    }
  }

  void sortByRating() {
    isRatingAscending.value = !isRatingAscending.value;
    // Note: Since stores currently don't have a reliable 'rating' in the Map, 
    // we'll assume a default or use the first piece's rating if available.
    // For now, let's just reverse the list or use a placeholder logic.
    filteredStores.sort((a, b) {
      final ratingA = (a['rating'] ?? 0.0);
      final ratingB = (b['rating'] ?? 0.0);
      return isRatingAscending.value ? ratingA.compareTo(ratingB) : ratingB.compareTo(ratingA);
    });
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
