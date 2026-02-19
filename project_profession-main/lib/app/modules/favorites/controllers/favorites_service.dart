import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class FavoritesService extends GetxController {
  final favoriteItems = <FavoriteItem>[].obs;
  final _storage = GetStorage();
  final String _storageKey = 'favorites_full_list';

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    final stored = _storage.read<List>(_storageKey);
    if (stored != null) {
      favoriteItems.assignAll(stored.map((e) => FavoriteItem.fromJson(e)).toList());
    }
  }

  bool isFavorite(String id) => favoriteItems.any((element) => element.id == id);

  void toggleFavorite({
    required String id,
    required String title,
    required String price,
    required String image,
    required String type, // 'service' or 'product'
    required Map<String, dynamic> data, // Store full original item JSON
  }) {
    if (isFavorite(id)) {
      favoriteItems.removeWhere((element) => element.id == id);
    } else {
      favoriteItems.add(FavoriteItem(
        id: id,
        title: title,
        price: price,
        image: image,
        type: type,
        data: data,
      ));
    }
    _saveToStorage();
  }

  void removeFavorite(String id) {
    favoriteItems.removeWhere((element) => element.id == id);
    _saveToStorage();
  }

  void _saveToStorage() {
    _storage.write(_storageKey, favoriteItems.map((e) => e.toJson()).toList());
  }
}

class FavoriteItem {
  final String id;
  final String title;
  final String price;
  final String image;
  final String type;
  final Map<String, dynamic> data;

  FavoriteItem({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.type,
    required this.data,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'image': image,
    'type': type,
    'data': data,
  };

  factory FavoriteItem.fromJson(Map<String, dynamic> json) => FavoriteItem(
    id: json['id'] ?? '',
    title: json['title'] ?? '',
    price: json['price'] ?? '',
    image: json['image'] ?? '',
    type: json['type'] ?? 'product',
    data: Map<String, dynamic>.from(json['data'] ?? {}),
  );
}
