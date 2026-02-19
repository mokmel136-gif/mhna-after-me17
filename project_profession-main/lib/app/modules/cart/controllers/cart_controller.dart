import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class CartController extends GetxController {
  final cartItems = <CartItem>[].obs;
  final subtotal = 0.0.obs;
  final deliveryFee = 25.0.obs;
  final total = 0.0.obs;
  final isLoading = true.obs;
  
  final _storage = GetStorage();
  final String _storageKey = 'cart_items';

  @override
  void onInit() {
    super.onInit();
    loadCartData();
    // Listen to changes and save to storage
    ever(cartItems, (_) => _saveCartToStorage());
  }

  Future<void> loadCartData() async {
    try {
      isLoading.value = true;
      
      // Try loading from storage first
      final storedItems = _storage.read<List>(_storageKey);
      if (storedItems != null) {
        cartItems.assignAll(storedItems.map((item) => CartItem.fromJson(item)).toList());
      } else {
        // If not in storage, try loading from JSON file
        final String jsonString = await rootBundle.loadString('assets/json/app_data.json');
        final Map<String, dynamic> jsonData = json.decode(jsonString);
        final List<dynamic> items = jsonData['cart_items'] ?? [];
        cartItems.assignAll(items.map((item) => CartItem.fromJson(item)).toList());
      }
      
      _calculateTotals();
    } catch (e) {
      print('Error loading cart data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void _saveCartToStorage() {
    final itemsToSave = cartItems.map((item) => item.toJson()).toList();
    _storage.write(_storageKey, itemsToSave);
  }


  void _calculateTotals() {
    double sub = 0;
    for (var item in cartItems) {
      sub += item.price * item.quantity.value;
    }
    subtotal.value = sub;
    total.value = sub + deliveryFee.value;
  }

  void incrementQuantity(String itemId) {
    final item = cartItems.firstWhere((item) => item.id == itemId);
    item.quantity.value++;
    _calculateTotals();
    _saveCartToStorage(); // Save manually because RxInt change doesn't trigger 'ever' on List
  }

  void decrementQuantity(String itemId) {
    final item = cartItems.firstWhere((item) => item.id == itemId);
    if (item.quantity.value > 1) {
      item.quantity.value--;
      _calculateTotals();
      _saveCartToStorage();
    } else {
      removeItem(itemId);
    }
  }

  void removeItem(String itemId) {
    cartItems.removeWhere((item) => item.id == itemId);
    _calculateTotals();
  }

  void addToCart(CartItem item) {
    final existingItemIndex = cartItems.indexWhere((element) => element.id == item.id);
    if (existingItemIndex != -1) {
      cartItems[existingItemIndex].quantity.value += item.quantity.value;
    } else {
      cartItems.add(item);
    }
    _calculateTotals();
    _saveCartToStorage();
    Get.snackbar(
      'تمت الإضافة',
      'تم إضافة ${item.title} إلى السلة بنجاح',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.primaryColor.withOpacity(0.1),
    );
  }

  void clearCart() {
    cartItems.clear();
    _calculateTotals();
  }
}

class CartItem {
  final String id;
  final String title;
  final double price;
  final String image;
  final RxInt quantity;

  CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'image': image,
      'quantity': quantity.value,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      quantity: (json['quantity'] ?? 1).obs,
    );
  }
}
