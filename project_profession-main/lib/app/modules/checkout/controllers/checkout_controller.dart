import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_profession/app/modules/cart/controllers/cart_controller.dart';
import 'package:project_profession/app/modules/orders/controllers/orders_controller.dart';
import 'package:project_profession/app/routes/app_pages.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../main/controllers/main_controller.dart';

class CheckoutController extends GetxController {
  final couponController = TextEditingController();
  
  final cartController = Get.find<CartController>();
  final ordersController = Get.find<OrdersController>();
  
  final orderItems = <Map<String, dynamic>>[].obs;
  final selectedAddress = <String, String>{}.obs;
  final selectedPaymentMethod = 'cod'.obs;
  
  final subtotal = 0.0.obs;
  final deliveryFee = 25.0.obs;
  final discount = 0.0.obs;
  final total = 0.0.obs;
  
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    initializeDateFormatting('ar', null);
    _loadOrderData();
    _loadDefaultAddress();
    _calculateTotal();
  }

  void _loadOrderData() {
    orderItems.assignAll(cartController.cartItems.map((item) => {
      'id': item.id,
      'title': item.title,
      'price': item.price,
      'quantity': item.quantity.value,
      'image': item.image
    }).toList());
    
    subtotal.value = cartController.subtotal.value;
  }

  void _loadDefaultAddress() {
    selectedAddress.value = {
      'title': 'المنزل',
      'address': 'شارع الأمير سلطان, حي المحمدية, جدة',
    };
  }

  void _calculateTotal() {
    total.value = subtotal.value + deliveryFee.value - discount.value;
  }

  Future<void> changeAddress() async {
    final result = await Get.toNamed(Routes.ADDRESS);
    if (result != null && result is Map<String, String>) {
      selectedAddress.value = result;
    }
  }

  void selectPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }

  void applyCoupon() {
    final code = couponController.text.trim();
    if (code.isEmpty) return;
    
    if (code.toUpperCase() == 'SAVE10') {
      discount.value = subtotal.value * 0.10;
      _calculateTotal();
      Get.snackbar(
        'تم تطبيق الكوبون',
        'حصلت على خصم 10%',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'كوبون غير صالح',
        'الرجاء التأكد من صحة الكوبون',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> placeOrder() async {
    if (cartController.cartItems.isEmpty) {
      Get.snackbar('خطأ', 'السلة فارغة');
      return;
    }

    isLoading.value = true;
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    final newOrder = OrderItem(
      id: (DateTime.now().millisecondsSinceEpoch % 100000).toString(),
      date: DateFormat('d MMMM yyyy', 'ar').format(DateTime.now()),
      status: 'جديد',
      total: total.value,
      subtotal: subtotal.value,
      deliveryFee: deliveryFee.value,
      itemCount: cartController.cartItems.length,
      deliveryAddress: selectedAddress.value['address'] ?? '',
      products: List<Map<String, dynamic>>.from(orderItems),
    );

    ordersController.addOrder(newOrder);
    cartController.clearCart();
    
    isLoading.value = false;
    
    Get.snackbar(
      'تم بنجاح',
      'تم إرسال طلبك بنجاح',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.8),
      colorText: Colors.white,
    );

    // Navigate to My Orders tab in Main page
    final mainController = Get.find<MainController>();
     // Index of Orders tab
    Get.offAllNamed(Routes.MAIN);
  }

  @override
  void onClose() {
    couponController.dispose();
    super.onClose();
  }
}
